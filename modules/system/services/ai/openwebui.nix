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
  options.lv426.services.ai.openwebui.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable openwebui";
  };

  config = mkIf config.lv426.services.ai.openwebui.enable {

    services.open-webui = {
      enable = true;
      host = "0.0.0.0";
      port = 8080;
      openFirewall = true;
      environment = {
        ANONYMIZED_TELEMETRY = "False";
        DO_NOT_TRACK = "True";
        SCARF_NO_ANALYTICS = "True";
      };
    };
  };
}