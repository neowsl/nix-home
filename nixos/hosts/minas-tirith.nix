{
  config,
  pkgs,
  pkgs-unstable,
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
  };

  catppuccin = {
    enable = true;
    accent = "lavender";
  };

  time.timeZone = "America/Los_Angeles";
  i18n.defaultLocale = "en_GB.UTF-8";

  console = {
    font = "Lat2-Terminus16";
    useXkbConfig = true;
  };

  boot = {
    kernel.sysctl = {
      "net.ipv4.ip_forward" = 1;
      "net.ipv6.conf.all.forwarding" = 1;
      "net.ipv6.conf.all.accept_ra" = 2;
    };
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = true;
    };
  };

  networking = {
    hostName = "minas-tirith";
    firewall.enable = true;
    networkmanager.enable = true;
  };

  users = {
    defaultUserShell = pkgs.fish;
    users.neo = {
      isNormalUser = true;
      hashedPasswordFile = config.sops.secrets."neo-password".path;
      extraGroups = [
        "wheel"
        "networkmanager"
      ];
      linger = true; # allow systemd services to linger
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB5KPYdxu6jltkCLAvofOJz7axBWBMDyToSf/7UfvkJm neo@rivendell"
      ];
    };
  };

  sops = {
    defaultSopsFile = ../secrets/secrets.yaml;
    defaultSopsFormat = "yaml";
    # decrypt with host SSH key (ssh-to-age)
    # no separate age key file on server
    age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

    secrets = {
      "cloudflared-tunnel.json" = {
        owner = "root";
        group = "root";
        mode = "0400";
        restartUnits = [ "cloudflared-tunnel-876e057d-dd25-4e7a-89c8-f242719b4a6a.service" ];
      };
      "miniflux-admin.env" = {
        owner = "root";
        group = "root";
        mode = "0400";
        restartUnits = [ "miniflux.service" ];
      };
      "forgejo-runner-uuid" = { };
      "forgejo-runner-token" = { };
      "forgesync.env" = {
        owner = "root";
        group = "root";
        mode = "0400";
        restartUnits = [ "forgesync-job-github.service" ];
      };
      "neo-password" = {
        neededForUsers = true;
      };
    };

    templates."forgejo-runner-config.yaml" = {
      path = "/etc/forgejo-runner/config.yaml";
      owner = "root";
      group = "root";
      mode = "0400";
      content = ''
        server:
          connections:
            forgejo:
              url: https://git.nealwang.dev
              uuid: ${config.sops.placeholder."forgejo-runner-uuid"}
              token: ${config.sops.placeholder."forgejo-runner-token"}
        runner:
          labels:
            - mordor:docker://node:22-alpine
      '';
      restartUnits = [ "forgejo-runner.service" ];
    };
  };

  services = {
    cloudflare-warp = {
      enable = true;
      openFirewall = true;
    };
    cloudflared = {
      enable = true;
      package = pkgs-unstable.cloudflared;
      tunnels."876e057d-dd25-4e7a-89c8-f242719b4a6a" = {
        credentialsFile = config.sops.secrets."cloudflared-tunnel.json".path;
        default = "http_status:404";
        ingress = {
          "git.nealwang.dev" = "http://localhost:3001";
          "rss.nealwang.dev" = "http://localhost:3002";
          # port 3000 is used by Immich
          "wallpapers.nealwang.dev" = "http://localhost:3004";
          "photos.nealwang.dev" = "http://localhost:2283";
          "folio.nealwang.dev" = "http://localhost:7211";
        };
      };
    };
    displayManager.defaultSession = "cinnamon";
    forgejo = {
      enable = true;
      database.type = "postgres";
      lfs.enable = true;
      dump.enable = true;
      settings = {
        server = {
          DOMAIN = "git.nealwang.dev";
          ROOT_URL = "https://git.nealwang.dev/";
          HTTP_PORT = 3001;
          DISABLE_SSH = true;
        };
        service.DISABLE_REGISTRATION = true;
        session.COOKIE_SECURE = true;
      };
    };
    forgesync = {
      enable = true;
      jobs.github = {
        source = "https://git.nealwang.dev/api/v1";
        target = "github";
        settings = {
          remirror = true;
          on-commit = true;
          "mirror-interval" = "8h0m0s";
          "include-private" = true;
        };
        secretFile = config.sops.secrets."forgesync.env".path;
        timerConfig = {
          OnCalendar = "weekly";
          Persistent = true;
        };
      };
    };
    fstrim.enable = true;
    immich = {
      enable = true;
      package = pkgs-unstable.immich;
      port = 2283;
      host = "0.0.0.0";
      openFirewall = true;
    };
    miniflux = {
      enable = true;
      createDatabaseLocally = true;
      adminCredentialsFile = config.sops.secrets."miniflux-admin.env".path;
      config = {
        BASE_URL = "https://rss.nealwang.dev";
        FEVER = 1;
        LISTEN_ADDR = "127.0.0.1:3002";
        POLLING_FREQUENCY = 60;
      };
    };
    nginx = {
      enable = true;
      virtualHosts."wallpapers.nealwang.dev" = {
        listen = [
          {
            addr = "127.0.0.1";
            port = 3004;
          }
        ];
        root = "/var/lib/wallpapers";

        locations."= /wallpapers.json".extraConfig = ''
          add_header Access-Control-Allow-Origin * always;
          add_header Cache-Control "no-store" always;
        '';

        locations."/".extraConfig = ''
          autoindex off;
        '';
      };
    };
    openssh = {
      enable = true;
      settings = {
        PubkeyAuthentication = true;
        MaxAuthTries = 3;
        PasswordAuthentication = false;
        PermitRootLogin = "prohibit-password";
        TrustedUserCAKeys = "/etc/ssh/cloudflare-ca.pub";
        Macs = [
          "hmac-sha2-512-etm@openssh.com"
          "hmac-sha2-256-etm@openssh.com"
          "umac-128-etm@openssh.com"
          "hmac-sha2-512"
          "hmac-sha2-256"
        ];
      };
    };
    xserver = {
      enable = true;
      desktopManager.cinnamon.enable = true;
      displayManager.lightdm.enable = true;
    };
  };

  systemd.services = {
    "cloudflared-tunnel-876e057d-dd25-4e7a-89c8-f242719b4a6a" = {
      restartIfChanged = false; # plain switches never touch the tunnel
      serviceConfig = {
        Restart = lib.mkForce "always";
        RestartSec = 5;
        StartLimitIntervalSec = 0; # never give up permanently
      };
    };
    forgejo-runner = {
      description = "Forgejo Actions Runner (gimli)";
      wants = [
        "network-online.target"
        "docker.service"
      ];
      after = [
        "network-online.target"
        "docker.service"
      ];
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.forgejo-runner}/bin/forgejo-runner daemon --config /etc/forgejo-runner/config.yaml";
        User = "root";
        Restart = "on-failure";
        RestartSec = 2;
        StateDirectory = "forgejo-runner";
        WorkingDirectory = "/var/lib/forgejo-runner";
      };
    };
  };

  virtualisation = {
    docker.enable = true;
    oci-containers = {
      backend = "docker";
      containers = {
        git-pages = {
          # static sites all on port 4000
          image = "codeberg.org/git-pages/git-pages:latest";
          ports = [ "127.0.0.1:4000:3000" ];
          volumes = [ "/var/lib/git-pages/data:/app/data" ];
          environment = {
            # raise limits for larger builds
            PAGES_LIMITS_MAX_SITE_SIZE = "512M";
            PAGES_LIMITS_UPDATE_TIMEOUT = "5m";
          };
        };
        immich-folio = {
          image = "ghcr.io/phareworks/immich-folio:0.24.0";
          ports = [ "127.0.0.1:7211:7211" ];
          volumes = [ "/var/lib/immich-folio/content:/app/content" ];
          environment = {
            IMMICH_API_URL = "http://host.docker.internal:2283";
            TRUSTED_PROXY_HOPS = "1";
          };
          extraOptions = [ "--add-host=host.docker.internal:host-gateway" ];
        };
      };
    };
  };

  programs = {
    fish.enable = true;
    niri.enable = true;
  };

  environment.systemPackages = with pkgs; [
    git
  ];
}
