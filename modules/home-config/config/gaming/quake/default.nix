{
  options,
  config,
  lib,
  pkgs,
  namespace,
  ...
}:
with lib;
{
  options.lv426.gaming.quake.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable quake";
  };

  config = mkIf config.lv426.gaming.quake.enable {
    home = {
      packages = with pkgs; [
        ironwail
      ];

      shellAliases.quake = "${pkgs.ironwail}/bin/ironwail -basedir ${config.home.homeDirectory}/Games/Quake/";
    };

    xdg.desktopEntries.quake = {
      name = "Quake";
      comment = "Launch Quake (Ironwail)";
      exec = "${pkgs.ironwail}/bin/ironwail -basedir ${config.home.homeDirectory}/Games/Quake/";
      categories = [ "Game" ];
      terminal = false;
    };
  };
}