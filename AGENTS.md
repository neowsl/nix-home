# home-manager dotfiles

Dual-flake repo. Root flake = home-manager (`rivendell`, `osgiliath`,
`minas-tirith` home configs via `hosts/` + `modules/`). `nixos/` is a
separate NixOS subflake for servers (`nixos/hosts/`, its own `flake.lock`).

## Commands

- Apply laptop config: `home-manager switch --flake .#<host>` (host = hostname)
- Server deploy (run on minas-tirith after pull): `just sync-nixos && sudo nixos-rebuild switch --flake /etc/nixos#minas-tirith`
- Server health (read-only, runs from laptop): `just verify-homelab`
- Validate NixOS edits locally (no full eval — `hardware-configuration.nix`
  lives only on the server): `nix-instantiate --parse <file>`

## Conventions

- Secrets live only in `nixos/secrets/secrets.yaml` (sops, age recipients in
  `nixos/.sops.yaml`). Never commit plaintext values; reference keys by name.
- Preference: keep repo root to config + code; docs live with their skill.
- Homelab server work (config, secrets, docs): load the `homelab-docs`
  skill first — it owns the runbook discipline.
