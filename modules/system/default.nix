{
  config,
  pkgs,
  lib,
  flake-inputs,
  ...
}:
with lib;
{
  imports = [
    flake-inputs.disko.nixosModules.disko
    flake-inputs.home-manager.nixosModules.home-manager
    flake-inputs.sops-nix.nixosModules.sops
    flake-inputs.stylix.nixosModules.stylix

    flake-inputs.noctalia.nixosModules.default
    flake-inputs.umbriel.nixosModules.default
    flake-inputs.comfyui-nix.nixosModules.default

    ./desktop
    ./services
    ./_bundles/audio.nix
    ./_bundles/secure_boot.nix
    ./apps/android.nix
  ];

  nix = {
    package = pkgs.nixVersions.latest;

    gc = {
      options = "--delete-older-than 14d";
      dates = "daily";
      automatic = true;
    };

    settings = {
      trusted-users = ["adam"];
      sandbox = "relaxed";
      auto-optimise-store = true;
      allowed-users = ["adam" "music" "tara"];             # My god it took me hours to realize you need the user here for home manager to work
      experimental-features = ["nix-command" "flakes"];
      http-connections = 50;
      warn-dirty = false;
      log-lines = 50;

      extra-substituters = [ 
        "https://noctalia.cachix.org"
        "https://cache.nixos-cuda.org"
        "https://comfyui.cachix.org"
      ];
      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
        "comfyui.cachix.org-1:33mf9VzoIjzVbp0zwj+fT51HG0y31ZTK3nzYZAX0rec="
      ];
    };
    # TODO: flake-utils-plus
    # generateRegistryFromInputs = true;
    # generateNixPathFromInputs = true;
    # linkInputs = true;
  };

  sops = {
    defaultSopsFile = "${flake-inputs.self}/secrets/secrets.yaml";
    defaultSopsFormat = "yaml";

    age = {
      sshKeyPaths = ["/etc/ssh/ssh_host_ed25519_key"];
      keyFile = "/var/lib/sops-nix/key.txt";
      generateKey = true;
    };
  };
  
  nixpkgs = {
    config.allowUnfree = true;
    overlays = [ 
      (import ../../overlays { inputs = flake-inputs; }).modifications
      flake-inputs.nur.overlays.default
      # flake-inputs.rust-overlay.overlays.default
    ];

    config.permittedInsecurePackages = [ 
      "electron-39.8.10" 
    ];
  };

  boot = {
    tmp.cleanOnBoot = true;
    kernelModules = [ "kvm-amd" "sg"];
    kernel.sysctl = { "vm.swappiness" = 20; };
    kernelPackages = pkgs.linuxPackages_zen;

    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };

  time.timeZone = "America/Toronto";

  i18n = {
    defaultLocale = "en_CA.UTF-8";
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit flake-inputs;
      nmEnabled = config.networking.networkmanager.enable;  # Determine if we're using nm or not
      lv426 = config.lv426;
    };
  };

  users = {
    defaultUserShell = pkgs.bash;
    users = {
      adam = { # I always exists, I am always here
        isNormalUser = true;
        initialPassword = "password";
        shell = pkgs.bash;
        extraGroups = [
          "wheel"
          "video"
          "kvm"
          "media"
        ] 
        ++ lib.optionals config.networking.networkmanager.enable [
          "networkmanager"
        ]
        ++ lib.optionals config.lv426.android.enable [
          "adbusers"
        ]
        ++ lib.optionals config.virtualisation.docker.enable [
          "docker"
        ];
      };
    };
    groups.media = {};
  };
  documentation = {
    dev.enable = true;
    man.cache.enable = true;
  };

  fonts = {
    enableDefaultPackages = true;
    fontDir = {
      enable = true;
    };
    fontconfig = {
      enable = true;
      defaultFonts = {
        # monospace = [ "0xProto Nerd Font" ];
        # sansSerif = [ "0xProto Nerd Font" ];
        # serif = [ "0xProto Nerd Font" ];
      };
    };
    packages = with pkgs; [
      nerd-fonts._0xproto
    ];
  };

  systemd = {
    # My systems never have usable root accounts anyway, so emergency
    # mode just drops into a shell telling me it can't log into root
    enableEmergencyMode = false;
    #services.syncthing.environment.STNODEFAULTFOLDER = "true"; # Don't create default ~/Sync folder
  };

  security.rtkit.enable = true;

  services = {
    udisks2.enable = true;
    fwupd.enable = true;
    # automatic-timezoned.enable = true;
    gnome.gnome-keyring.enable = true;
    power-profiles-daemon.enable = true;
  };

  hardware.enableRedistributableFirmware = true;

  networking = {
    firewall.enable = true;

    #hosts."0.0.0.0" = ["apresolve.spotify.com"];
  };

  environment = {
    systemPackages = with pkgs; [
      nano
      git
      openssl
      nh
      wget
      rar
      brightnessctl        # Screen/laptop brightness
      killall
      p7zip
      fzf                  # Fuzzy Finder
      jq                   # Better JSON parsing
      bc
      tmux

      htop
      #nvtop                # GPU Top
      fastfetch            # System stats fetching
      sysstat
      lm_sensors           # for `sensors` command
      ethtool
      pciutils             # lspci
      usbutils             # lsusb

      ## Dev stuff
      ### I dont need these system wide maybe
      # gnumake
      # gcc
      # glibc     
      # glibcInfo # glibc manpages (thank you https://sourcery.zone/articles/2025/03/c-man-pages-in-nixos/)
      man-pages
      just
    ];

    sessionVariables = {
      NIXOS_CONFIG = "/home/adam/pj/nixos-config";
      XDG_CACHE_HOME = "$HOME/.cache";
      XDG_CONFIG_HOME = "$HOME/.config";
      XDG_DATA_HOME = "$HOME/.local/share";
      XDG_BIN_HOME = "$HOME/.local/bin";
      # To prevent firefox from creating ~/Desktop.
      XDG_DESKTOP_DIR = "$HOME";
      EDITOR = "nano";
      BROWSER = "firefox";
      TERMINAL = "alacritty";

      NIXOS_OZONE_WL = "1";
    };
    variables = {
      # Make some programs "XDG" compliant.
      LESSHISTFILE = "$XDG_CACHE_HOME/less/history";
      LESSKEY = "$XDG_CACHE_HOME/less/lesskey";
      WGETRC = "$XDG_CONFIG_HOME/wgetrc";
    };
  };

  programs.nano.nanorc = ''
    set nowrap
    set tabstospaces
    set tabsize 4
  '';

  programs.git = {
    enable = true;
    lfs.enable = true;
  };

  system.stateVersion = "25.11";
}
