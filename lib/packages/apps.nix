{ pkgs, pkgs-unstable }:

# non-development apps
with pkgs;
[
  ani-cli
  art
  audacity
  chromium
  dl-librescore
  dux-files
  dux-calendar
  pkgs-unstable.electron-mail
  evince
  firefox-bin
  foliate
  gimp3
  inkscape
  kdePackages.kdenlive
  krita
  pkgs-unstable.legcord
  libreoffice-qt
  libresprite
  musescore
  obsidian
  qalculate-gtk
  seahorse
  steam
  vlc
  (thunar.override {
    thunarPlugins = [
      file-roller
      thunar-archive-plugin
      thunar-dropbox-plugin
      tumbler
    ];
  })
]
