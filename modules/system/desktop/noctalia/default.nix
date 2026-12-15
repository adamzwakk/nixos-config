{
  options,
  config,
  lib,
  pkgs,
  flake-inputs,
  ...
}:
with lib;
{
  options.lv426.desktop.noctalia.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable noctalia";
  };

  config = mkIf config.lv426.desktop.noctalia.enable {

    programs = {
      noctalia = {
        enable = true;

        # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
        recommendedServices.enable = true;
      };
      umbriel.enable = true;
    };

    environment.etc."greetd/environments".text = lib.mkAfter ''
      ${config.programs.umbriel.package}/bin/start-umbriel'';

    xdg.portal = {
      enable = true;
      extraPortals = [
        flake-inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
        pkgs.xdg-desktop-portal-gtk
      ];
      config.common = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
    };
  };
}