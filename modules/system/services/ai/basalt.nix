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
  options.lv426.services.ai.basalt.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable basalt";
  };

  config = mkIf config.lv426.services.ai.basalt.enable {
    
  };
}