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

## Emacs config layout

- `src/emacs/` follows Steve Purcell's `purcell/emacs.d` organization, not
  Doom's module layout: `early-init.el` handles early startup, `init.el`
  bootstraps and requires focused `lisp/init-*.el` modules, and each module
  provides its feature. Upstream hierarchy/reference:
  <https://github.com/purcell/emacs.d/tree/main>.
- When advising where Emacs features belong, use that layout and the existing
  local modules as the guide: themes/UI in `init-themes.el` or
  `init-gui-frames.el`; editing/completion in `init-editing-utils.el`,
  `init-corfu.el`, or `init-minibuffer.el`; language-specific setup in a
  focused `init-<language>.el`; terminals in `init-terminals.el` (Purcell's
  module name; create it if needed).
- For a distinct feature with no suitable module, add
  `src/emacs/lisp/init-<topic>.el` and add its `(require 'init-<topic>)` to
  `src/emacs/init.el`. Prefer this Purcell-style organization over
  Doom-specific placement assumptions.
