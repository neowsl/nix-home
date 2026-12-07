{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-utils.url = "github:numtide/flake-utils";

    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        rust-overlay.follows = "rust-overlay";
      };
    };
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rex.url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";

    catppuccin.url = "github:catppuccin/nix/release-26.11";

    forgesync = {
      url = "github:lukaswrz/forgesync";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      flake-utils,
      lanzaboote,
      sops-nix,
      rex,
      catppuccin,
      forgesync,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      in
      {
        packages.default = pkgs.hello;
      }
    )
    // {
      nixosConfigurations.rivendell = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        modules = [
          ./hosts/rivendell.nix
          ./hardware-configuration.nix

          lanzaboote.nixosModules.lanzaboote
        ];
      };

      nixosConfigurations.minas-tirith =
        let
          pkgs-unstable = import nixpkgs-unstable {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
        in
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";

          specialArgs = { inherit pkgs-unstable; };

          modules = [
            ./hosts/minas-tirith.nix
            ./hardware-configuration.nix

            catppuccin.nixosModules.catppuccin
            sops-nix.nixosModules.sops
            rex.nixosModules.default
            forgesync.nixosModules.default
          ];
        };
    };
}
