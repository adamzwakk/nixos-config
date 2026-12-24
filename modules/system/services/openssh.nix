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
  options.lv426.services.openssh.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable openssh";
  };

  config = mkIf config.lv426.services.openssh.enable {
    services.openssh.enable = true;
  };
}