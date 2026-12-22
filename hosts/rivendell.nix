{
  inputs,
  pkgs,
  pkgsets,
  ...
}:

{
  home.packages =
    pkgsets.apps
    ++ pkgsets.cli
    ++ pkgsets.dev
    ++ pkgsets.fonts
    ++ pkgsets.fun
    ++ pkgsets.langs
    ++ pkgsets.system
    ++ [
      inputs.rex-rune.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

  services.rex.enable = true;
}
