{
  pkgs,
  lib,
  ...
}:

{
  system.stateVersion = "26.11";

  nixpkgs.config.allowUnfree = true;
  nix.settings = {
    auto-optimise-store = true;
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    # rex-rune build cache
    extra-substituters = [ "https://rex-rune.cachix.org" ];
    extra-trusted-public-keys = [
      "rex-rune.cachix.org-1:a4YAUumUdnqntmKL5x1x7tg5v6JQ7Th2S8oBIZlO71E="
    ];
  };

  time.timeZone = "America/Los_Angeles";
  i18n.defaultLocale = "en_GB.UTF-8";

  console = {
    font = "Lat2-Terminus16";
    useXkbConfig = true;
  };

  boot = {
    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      settings.reboot-for-bitlocker = true;
    };
    loader = {
      efi.canTouchEfiVariables = true;
      grub.enable = lib.mkForce false;
      systemd-boot.enable = false;
    };
    kernelParams = [ "nvme_core.default_ps_max_latency_us=0" ];
  };

  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
    graphics.enable32Bit = true;
    opentabletdriver.enable = true;
  };

  networking = {
    firewall = {
      # enable = true;
      enable = false; # for uxplay
      allowedTCPPorts = [
        7000
        7001
        7100
      ];
      allowedUDPPorts = [
        6000
        6001
        7011
      ];
    };
    hostName = "rivendell";
    networkmanager.enable = true;
    resolvconf.dnsExtensionMechanism = false;
    wireless.enableHardening = false;
  };

  users = {
    defaultUserShell = pkgs.fish;
    users.neo = {
      extraGroups = [
        "wheel"
        "networkmanager"
        "audio"
        "adbusers"
        "dialout"
      ];
      isNormalUser = true;
    };
  };

  security = {
    pam.services = {
      hyprlock = { };
      login.enableGnomeKeyring = true;
    };
    polkit.enable = true;
    rtkit.enable = true;
  };

  services = {
    # https://taoa.io/posts/Setting-up-ipad-screen-mirroring-on-nixos
    avahi = {
      enable = true;
      nssmdns4 = true;
      publish = {
        enable = true;
        addresses = true;
        domain = true;
        userServices = true;
        workstation = true;
      };
    };
    blueman.enable = true;
    cloudflare-warp = {
      enable = true;
      openFirewall = true;
    };
    displayManager.dms-greeter = {
      enable = true;
      compositor.name = "niri";
      configHome = "/home/neo";
    };
    gnome.gnome-keyring.enable = true;
    gvfs.enable = true;
    illum.enable = true;
    input-remapper.enable = true;
    keyd = {
      enable = true;
      keyboards.default = {
        ids = [ "*" ];
        settings.main = {
          capslock = "esc";
          esc = "capslock";
        };
      };
    };
    logind.settings.Login = {
      HandleLidSwitch = "suspend";
      HandlePowerKey = "suspend";
    };
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
      wireplumber.enable = true;
    };
    postgresql = {
      enable = true;
      authentication = lib.mkForce ''
        # Generated file; do not edit!
        # TYPE  DATABASE        USER            ADDRESS                 METHOD
        local   all             all                                     trust
        host    all             all             127.0.0.1/32            trust
        host    all             all             ::1/128                 trust
      '';
    };
    printing = {
      enable = true;
      drivers = with pkgs; [
        cups-filters
        cups-browsed
      ];
    };
    ratbagd.enable = true;
    tailscale.enable = true;
    tlp = {
      enable = true;
      settings = {
        START_CHARGE_THRESH_BAT0 = 40;
        STOP_CHARGE_THRESH_BAT0 = 80;
        # START_CHARGE_THRESH_BAT0 = 99;
        # STOP_CHARGE_THRESH_BAT0 = 100;
      };
    };
    udev = {
      extraRules = ''
        SUBSYSTEM=="usb", ATTRS{idVendor}=="0d28", ATTRS{idProduct}=="0204", MODE="0666"
      '';
      packages = with pkgs; [
        platformio-core
        libwacom
        (writeTextFile {
          name = "52-xilinx-digilent-usb.rules";
          text = ''
            ATTR{idVendor}=="1443", MODE:="666"
            ACTION=="add", ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", MODE:="666"
          '';

          destination = "/etc/udev/rules.d/52-xilinx-digilent-usb.rules";
        })
        (writeTextFile {
          name = "52-xilinx-ftdi-usb.rules";
          text = ''
            ACTION=="add", ATTR{idVendor}=="0403", ATTR{manufacturer}=="Xilinx", MODE:="666"
          '';

          destination = "/etc/udev/rules.d/52-xilinx-ftdi-usb.rules";
        })
        (writeTextFile {
          name = "52-xilinx-pcusb.rules";
          text = ''
            ATTR{idVendor}=="03fd", ATTR{idProduct}=="0008", MODE="666"
            ATTR{idVendor}=="03fd", ATTR{idProduct}=="0007", MODE="666"
            ATTR{idVendor}=="03fd", ATTR{idProduct}=="0009", MODE="666"
            ATTR{idVendor}=="03fd", ATTR{idProduct}=="000d", MODE="666"
            ATTR{idVendor}=="03fd", ATTR{idProduct}=="000f", MODE="666"
            ATTR{idVendor}=="03fd", ATTR{idProduct}=="0013", MODE="666"
            ATTR{idVendor}=="03fd", ATTR{idProduct}=="0015", MODE="666"
          '';

          destination = "/etc/udev/rules.d/52-xilinx-pcusb.rules";
        })
      ];
    };
    udisks2.enable = true;
    upower.enable = true;
    xserver.enable = true;
  };

  systemd.user.services.niri.enableDefaultPath = false;

  programs = {
    dconf.enable = true;
    fish.enable = true;
    niri.enable = true;
  };

  environment.systemPackages = with pkgs; [
    git
    sbctl
    xwayland-satellite
  ];

  gtk.iconCache.enable = true;
}
