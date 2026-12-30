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
  options.lv426.apps.spotify.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable spotify";
  };

  config = mkIf config.lv426.apps.spotify.enable {

    home.packages = with pkgs; [
      spotify-player
    ];
  };
}