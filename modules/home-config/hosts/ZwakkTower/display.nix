{ flake-inputs, pkgs, lib, config, lv426, ... }:
{
  # https://wiki.hyprland.org/Configuring/Monitors/
  wayland.windowManager = {
    hyprland.settings.monitor = [{
      output = "";
      mode = "highrr";
      position = "auto";
      scale = 1;
    }];

    niri.settings.output = {
    _args = [ "DP-2" ];
      mode = "3440x1440";
    };
  };
  
  programs = {
    noctalia.settings.wallpaper.directory = "${flake-inputs.self}/_wallpapers/ultrawide_21x9/";
    umbriel.settings.output."DP-2" = {
      mode = "3440x1440@164";
      scale = 1.0;
      position = [ 0 0 ];
      vrr = "fullscreen";
      hdr = "auto";
    };
  };

  programs.waybar.style = lib.optionalString config.programs.waybar.enable ''
    * {
        font-family: '0xProto Nerd Font';
        font-size: 14px;
        min-height: 0;
      }
  '';
}