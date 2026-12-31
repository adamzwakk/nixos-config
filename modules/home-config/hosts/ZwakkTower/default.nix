{ flake-inputs, pkgs, lib, config, lv426, ... }:
{
  imports = [
    ../../config
  ];

  home-manager = {
    sharedModules = [./display.nix];
    users.adam = {config, ...}: {
      imports = [../../users/adam];
      lv426 = {
        apps = {
          alacritty.enable = true;
          audacity.enable = true;
          bitwarden.enable = true;
          browsers = {
            chrome.enable = true;
            firefox.enable = true;
            # ladybird.enable = true;
            tor.enable = true;
          };
          discord.enable = true;
          filezilla.enable = true;
          gimp.enable = true;
          mpv.enable = true;
          obs-studio.enable = true;
          obsidian.enable = true;
          qbittorrent.enable = true;
          rss.enable = true;
          spotify.enable = true;
          vscode.enable = true;
        };

        gaming = {
          doom.enable = true;
          emulation.enable = true;
          quake.enable = true;
        };

        bundles = {
          programming.enable = true;
          wayland_tiling.enable = true;
        };

        services = {
          syncthing.enable = true;
          wlsunset.enable = true;
        };
      };

      home = {
        packages = with pkgs; [
          hugin
          kdePackages.kdenlive
          # makemkv
          # handbrake
          transmission-remote-gtk
        ];
      };

      stylix.enable = true;

      sops = {
        secrets."syncthing/ZwakkTower/key" = {};
        secrets."syncthing/ZwakkTower/cert" = {};
      };

      services = {
        syncthing = {
          key = config.sops.secrets."syncthing/ZwakkTower/key".path;
          cert = config.sops.secrets."syncthing/ZwakkTower/cert".path;
        };
      };
    };
  };
}