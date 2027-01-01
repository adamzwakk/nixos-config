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
          browsers.firefox.enable = true;
          discord.enable = true;
          filezilla.enable = true;
          gimp.enable = true;
          mpv.enable = true;
          obs-studio.enable = true;
          obsidian.enable = true;
          vscode.enable = true;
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

      stylix.enable = true;
    };
  };
}