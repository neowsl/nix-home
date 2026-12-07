# NixOS PostgreSQL major-version upgrade runbook

Backup-first procedure for major PostgreSQL upgrades on NixOS. This was refined
from the `minas-tirith` PostgreSQL 17 → 18 recovery. It upgrades the **whole
cluster** (all databases, roles, and extensions), not just one application.

> **Do not copy/paste this as one unattended script.** Check each gate before
> continuing. If `pg_upgrade --check` fails, fix the reported issue and rerun the
> check; do not run the real upgrade until it passes.

## Why this matters on NixOS

Changing NixOS releases can change the default PostgreSQL major version. NixOS
uses versioned data directories such as `/var/lib/postgresql/17` and
`/var/lib/postgresql/18`; switching the package does **not** migrate data. The
new service can initialize a fresh cluster while the previous cluster remains
on disk. Symptoms include empty app databases, missing users, and missing
repositories even though the services are active.

The `minas-tirith` incident followed a NixOS 26.11 switch: PostgreSQL 18 started
on `/var/lib/postgresql/18`, while the existing PostgreSQL 17 cluster remained
at `/var/lib/postgresql/17`. Forgejo, Immich, and Miniflux use separate
databases in this shared cluster, so migrate the whole cluster.

## 0. Preflight

Run from a shell on the server with working `sudo` access. Confirm the source
and destination paths, active server version, available disk space, and the
source cluster's checksum setting:

```sh
sudo ls -la /var/lib/postgresql
sudo -u postgres psql -d postgres -Atc 'SHOW server_version;'
df -h /var/lib/postgresql
```

Identify the **actual old server package** from the old cluster's saved startup
arguments. This matters when the cluster uses extensions: a plain PostgreSQL
package may not include the old extension libraries.

```sh
OLD_POSTGRES="$(sudo awk 'NR == 1 {print $1}' /var/lib/postgresql/17/postmaster.opts)"
OLD_PG_BIN="$(dirname "$OLD_POSTGRES")"
OLD_PG_ROOT="$(dirname "$OLD_PG_BIN")"
printf 'Old PostgreSQL binary: %s\n' "$OLD_POSTGRES"
"$OLD_POSTGRES" --version
```

For VectorChord-backed Immich databases, verify the old package contains the
library referenced by the old cluster configuration:

```sh
test -f "$OLD_PG_ROOT/lib/vchord.so" && echo 'old vchord library present'
```

Check that the old cluster is cleanly shut down and whether it uses data
checksums:

```sh
sudo -u postgres "$OLD_PG_BIN/pg_controldata" /var/lib/postgresql/17 \
  | grep -E 'Database cluster state|Data page checksum version'
```

The `Data page checksum version` must match the new cluster initialized for
`pg_upgrade`. On PostgreSQL 18, checksums are enabled by default; if the old
cluster reports `0`, initialize the new cluster with `--no-data-checksums`.
If the old cluster reports `1`, initialize with `--data-checksums`.

## 1. Stop database clients and create a cold backup

Stop **all** clients of the cluster, including apps not listed here, then stop
PostgreSQL. Do not copy a live data directory.

```sh
sudo systemctl stop forgejo.service forgejo-runner.service miniflux.service immich-server.service
sudo systemctl stop postgresql.service
sudo systemctl is-active postgresql.service  # expect: inactive
```

Create a root-only archive of both clusters. Use a new backup directory for
each attempt and retain its printed path:

```sh
B="/var/backups/postgresql-major-upgrade-$(date +%Y%m%d-%H%M%S)"
sudo install -d -m 0700 "$B"
printf 'Backup directory: %s\n' "$B"

sudo tar --numeric-owner --xattrs --acls -cpf "$B/clusters.tar" \
  -C /var/lib/postgresql 17 18
sudo sha256sum "$B/clusters.tar" | sudo tee "$B/SHA256SUMS"
sudo sha256sum -c "$B/SHA256SUMS"
sudo tar -tf "$B/clusters.tar" >/dev/null
```

Do not continue unless the archive, checksum verification, and tar listing all
succeed. Prefer a second copy on separate storage for disaster recovery.

## 2. Preserve the current new-version cluster and initialize a clean target

The destination may already contain databases and roles created by a fresh app
startup. Preserve it; do not erase it. `pg_upgrade` needs a clean target
cluster.

```sh
TARGET_PRESERVED="/var/lib/postgresql/18.pre-upgrade-$(date +%Y%m%d-%H%M%S)"
sudo mv /var/lib/postgresql/18 "$TARGET_PRESERVED"
printf 'Preserved destination: %s\n' "$TARGET_PRESERVED"
```

Initialize the target with the same locale, encoding, and checksum setting as
the source. Example for the `minas-tirith` source (`en_GB.UTF-8`, UTF8,
checksum version 0):

```sh
sudo -u postgres /run/current-system/sw/bin/initdb \
  --pgdata=/var/lib/postgresql/18 \
  --username=postgres \
  --encoding=UTF8 \
  --locale=en_GB.UTF-8 \
  --no-data-checksums
```

For a source with checksum version 1, use `--data-checksums` instead. Do not
change the source cluster's checksum state just to make the check pass.

## 3. Run `pg_upgrade --check`

Use the old package from `postmaster.opts`, the new package from the active
system profile, and any required new-server startup options. For VectorChord,
the target temporary server must preload `vchord.so`; otherwise the loadable
library check fails even though the new package includes the extension.

```sh
NEW_PG_BIN=/run/current-system/sw/bin
sudo -u postgres env OLD_PG_BIN="$OLD_PG_BIN" NEW_PG_BIN="$NEW_PG_BIN" sh -c '
  cd /var/lib/postgresql &&
  "$NEW_PG_BIN/pg_upgrade" \
    --old-bindir="$OLD_PG_BIN" \
    --new-bindir="$NEW_PG_BIN" \
    --old-datadir=/var/lib/postgresql/17 \
    --new-datadir=/var/lib/postgresql/18 \
    --new-options="-c shared_preload_libraries=vchord.so" \
    --check
'
```

Adapt the versioned paths and `--new-options` to the host's config. If no
preloaded extension is required, omit `--new-options`. To determine the
configured preload value, inspect the NixOS-generated PostgreSQL config; do not
guess it. The check must end with `Clusters are compatible` before proceeding.

### Common check failures

- **`could not access file "vchord.so"` starting the source:** the selected
  old binary package lacks VectorChord. Use the old `postgresql-and-plugins`
  package recorded in `postmaster.opts`, not a bare `postgresql_17` build.
- **`vchord must be loaded via shared_preload_libraries`:** pass the matching
  preload setting with `--new-options` for the temporary PG18 server.
- **Missing loadable libraries:** read the `loadable_libraries.txt` path named
  by `pg_upgrade`; ensure the corresponding extensions are included in the new
  PostgreSQL package before proceeding.
- **Checksum mismatch:** create the target with checksum setting matching the
  source, then rerun the check.

## 4. Perform the upgrade

Only after the check passes, run the same command **without `--check`**. Keep
the default copy mode; do not add `--link` or `--swap` when retaining a
recoverable source cluster is important.

```sh
NEW_PG_BIN=/run/current-system/sw/bin
sudo -u postgres env OLD_PG_BIN="$OLD_PG_BIN" NEW_PG_BIN="$NEW_PG_BIN" sh -c '
  cd /var/lib/postgresql &&
  "$NEW_PG_BIN/pg_upgrade" \
    --old-bindir="$OLD_PG_BIN" \
    --new-bindir="$NEW_PG_BIN" \
    --old-datadir=/var/lib/postgresql/17 \
    --new-datadir=/var/lib/postgresql/18 \
    --new-options="-c shared_preload_libraries=vchord.so"
'
```

Use the same `--new-options` as the successful check. If the upgrade fails
after it reports `Performing Upgrade`, do not start applications; follow the
error output and preserve both clusters and the backup. A failed target may
need a fresh `initdb` before retrying. Never delete the old cluster as a
troubleshooting shortcut.

## 5. Start PostgreSQL, apply generated extension updates, and address collations

After `Upgrade Complete`, start only PostgreSQL first. NixOS's pre-start
script installs the generated service configuration, including configured
preload libraries.

```sh
sudo systemctl start postgresql.service
sudo systemctl status postgresql.service --no-pager -l
sudo -u postgres psql -d postgres -Atc 'SHOW server_version;'
```

Stop if PostgreSQL does not start or reports the wrong major version. If
`pg_upgrade` generated `/var/lib/postgresql/update_extensions.sql`, apply it as
the `postgres` superuser:

```sh
sudo -u postgres /run/current-system/sw/bin/psql \
  -d postgres -v ON_ERROR_STOP=1 \
  -f /var/lib/postgresql/update_extensions.sql
```

If `pg_upgrade` reported collation-version mismatches, **reindex each affected
database before refreshing its recorded collation version**. Include
`template1` if it was reported; do not include `template0` merely because a
query shows it, since its recorded version is intentionally NULL.

Example for the incident databases:

```sh
for db in template1 postgres forgejo immich miniflux; do
  sudo -u postgres /run/current-system/sw/bin/reindexdb --dbname="$db" || break
done

for db in template1 postgres forgejo immich miniflux; do
  sudo -u postgres /run/current-system/sw/bin/psql \
    -d postgres -v ON_ERROR_STOP=1 \
    -c "ALTER DATABASE \"$db\" REFRESH COLLATION VERSION;" || break
done
```

Use the actual affected databases from the upgrade output on other hosts. Check
for remaining mismatches, excluding `template0`:

```sh
sudo -u postgres /run/current-system/sw/bin/psql -d postgres -P pager=off -c \
  "SELECT datname, datcollversion,
          pg_database_collation_actual_version(oid) AS actual_version
   FROM pg_database
   WHERE datname <> 'template0'
     AND datcollversion IS DISTINCT FROM
         pg_database_collation_actual_version(oid);"
```

Expect zero rows. Run the statistics commands suggested by `pg_upgrade` (PG18
example):

```sh
sudo -u postgres /run/current-system/sw/bin/vacuumdb \
  --all --analyze-in-stages --missing-stats-only
sudo -u postgres /run/current-system/sw/bin/vacuumdb \
  --all --analyze-only
```

## 6. Validate, then start applications

Before starting apps, verify the expected databases, roles, and extension
state:

```sh
sudo -u postgres psql -d postgres -P pager=off -c \
  "SELECT datname, pg_get_userbyid(datdba) AS owner
   FROM pg_database
   WHERE NOT datistemplate
   ORDER BY datname;"
sudo -u postgres psql -d immich -P pager=off -c \
  "SELECT extname, extversion FROM pg_extension ORDER BY extname;"
```

Then start applications in dependency order and inspect status:

```sh
sudo systemctl start forgejo.service
sudo systemctl start miniflux.service
sudo systemctl start immich-server.service
sudo systemctl start forgejo-runner.service
systemctl is-active postgresql forgejo miniflux immich-server forgejo-runner
```

For Forgejo, verify the restored account through the admin CLI using the
configured service binary and config path, then check the login page and a
known repository. Also verify the other apps. The existing homelab checks are
documented in [`HOMELAB.md`](HOMELAB.md) and can be run with `just verify-homelab`.

**Do not run `delete_old_cluster.sh` or remove the saved PG18 directory or
backup until sign-in, repositories, Immich, Miniflux, and the runner are
verified.**

## Preventive practice

Pin `services.postgresql.package` explicitly in the NixOS config when a major
version change is not intended. Plan major PostgreSQL upgrades separately from
routine NixOS updates, and retain versioned cluster directories and backups
until validation is complete.
