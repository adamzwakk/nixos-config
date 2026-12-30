{
  lib,
  config,
  pkgs,
  flake-inputs,
  ...
}:
let 
  wallpaper = "${flake-inputs.self}/_wallpapers/3x2/wallhaven-k71581.jpg";
in
{
  imports = [
    ../config
    ../config/_bundles/programming
    ../config/_bundles/wayland_tiling
  ];

  lv426 = {
    apps = {
      alacritty.enable = true;
      audacity.enable = true;
      bitwarden.enable = true;
      browsers = {
        chrome.enable = false;
        firefox.enable = true;
        tor.enable = false;
      };
      discord.enable = true;
      filezilla.enable = true;
      gimp.enable = true;
      mpv.enable = true;
      obs-studio.enable = true;
      obsidian.enable = true;
      vscode.enable = true;
    };

    services = {
      syncthing.enable = true;
      wlsunset.enable = true;
    };
  };

  stylix = {
    enable = true;
    # image = wallpaper;
  };

  wayland.windowManager.niri.settings.layout.default-column-width = { proportion = 0.7; };
  programs = {
    noctalia.settings.wallpaper.directory = "${flake-inputs.self}/_wallpapers/3x2/";
    umbriel.settings = {
      layout.scrolling.default_extent_fraction = lib.mkForce 0.667;
      output."eDP-1" = {
        mode = "2880x1920@120";
        scale = 1.5;
      };
    };

    waybar.style = lib.optionalString config.programs.waybar.enable ''
      * {
          font-family: '0xProto Nerd Font';
          font-size: 12px;
          min-height: 0;
        }
    '';
  };

  home.stateVersion = "26.11";
}