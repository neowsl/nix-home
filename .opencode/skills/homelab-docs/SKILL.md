---
name: homelab-docs
description: Homelab runbook discipline for minas-tirith. Use when changing nixos/ config, justfile deploy steps, sops secrets, or manual server setup.
---

# Homelab docs discipline

Repo: this worktree (`~/.config/home-manager` on trusted machines).
Server: `minas-tirith` (NixOS, reachable via `ssh minas-tirith`).
Runbook: [`HOMELAB.md`](HOMELAB.md) (sibling file in this skill directory —
read it for architecture, manual steps, and verification commands).

## Source of truth split

- `nixos/` is declarative truth (flake, host configs, sops secrets).
- `HOMELAB.md` is the runbook: only what *cannot* be declarative
  (Cloudflare dashboard clicks, manual copies, router UI, bootstrap order),
  plus pointers *into* the config (`wired via sops.secrets."..."`).
- Never commit secret values; reference sops keys by name only.

## Rules

- Any change to `nixos/hosts/*.nix`, `nixos/flake.nix`, `nixos/secrets/*`,
  `nixos/.sops.yaml`, `justfile`, or manual server steps MUST update
  `HOMELAB.md` (sibling file) in the same change.
- After editing: run `just verify-homelab` (read-only checks mirroring
  `HOMELAB.md` `## Verification`). If a check fails, treat it as a doc
  bug first: fix the doc, then the infra.
- `sudo` on minas-tirith prompts for a password over SSH; prefer
  `systemctl is-active` / `is-enabled` (no sudo) over `status` output,
  and use `ssh -t` where sudo is unavoidable.
- Full `nixos-rebuild` evaluation only works on the server
  (`hardware-configuration.nix` is host-local); locally, limit
  validation to `nix-instantiate --parse` and `nix flake metadata`.

## When to use me

Load this skill when the task touches the homelab server, its NixOS
config, its secrets, or its docs — even if the user didn't mention docs.
