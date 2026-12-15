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
  options.lv426.apps.browsers.ladybird.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable ladybird browser";
  };

  config = mkIf config.lv426.apps.browsers.ladybird.enable {

    home.packages = [
      pkgs.ladybird
    ];
  };
}