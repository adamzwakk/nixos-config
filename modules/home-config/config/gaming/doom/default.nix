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
  options.lv426.gaming.doom.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable doom";
  };

  config = mkIf config.lv426.gaming.doom.enable {
    home.packages = with pkgs; [
      uzdoom
      qzdl
    ];
  };
}