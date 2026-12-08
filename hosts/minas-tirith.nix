{ pkgsets, ... }:

{
  home.packages = pkgsets.cli ++ pkgsets.dev ++ pkgsets.langs;

  services.rex = {
    enable = true;
    tailscale = {
      enable = true;
      hostname = "minas-tirith";
    };
  };
}
