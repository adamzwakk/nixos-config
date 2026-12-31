{ flake-inputs, pkgs, lib, config, lv426, ... }:
{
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
}