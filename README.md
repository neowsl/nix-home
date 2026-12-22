# nix-home 🐬

> [NixOS](https://nixos.org) & [Home Manager](https://nix-community.github.io/home-manager) configuration files

This repository contains my development environment that I use for school and work.
Feel free to copy my dotfiles or leave suggestions!

## 🎨 Colour Scheme • [Catppuccin](https://github.com/catppuccin/catppuccin)

The common theme across all my applications! I use the **Mocha** flavour.

## 📝 Editor • [Neovim](https://neovim.io) / [Emacs](https://www.gnu.org/software/emacs)

I'll switch between the two every few months. Neovim is a blazingly-fast text modal editor. Emacs is a highly configurable operating system that happens to also be a decent text editor if you install the [Evil](https://github.com/emacs-evil/evil) extension.

## 💾 Terminal • [Ghostty](https://ghostty.org)

I use [fish](https://fishshell.com) to make using the CLI easier.
[Starship](https://starship.rs) gives a clean look to the prompt!

## 🪟 Tiling Compositor • [niri](https://niri-wm.github.io/niri/index.html)

Tiling windows means I can navigate quickly and effortlessly to what I need.
I recommend compiling a list of keybinds that you find easy to remember and use.
I previously used [XMonad](https://xmonad.org) and [Hyprland](https://hypr.land/).

## 🛠️ Managing dotfiles • [Home Manager](https://nix-community.github.io/home-manager)

I dislike having a system that requires mental gymnastics to understand.
Home Manager allows for a declarative approach to installing and configuring software.
For instance, all the packages on my system are in `home.packages`, so I can know what's installed at a glance.
Most of my setup can be found in `home.nix`!

## License

[GPL-3.0](https://github.com/mathletedev/nix-home/blob/main/LICENSE)
