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
  options.lv426.services.ai.ollama.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable ollama";
  };

  config = mkIf config.lv426.services.ai.ollama.enable {
    services.ollama = {
      enable = true;
      package = pkgs.ollama-cuda;
  
      environmentVariables = {
        OLLAMA_KEEP_ALIVE = "60m"; # how long a model stays in VRAM when idle
      };
  
      host = "0.0.0.0";
      openFirewall = true;

      user = "ollama";
      group = "ollama";
    };

    services.open-webui.environment.OLLAMA_BASE_URL = "http://127.0.0.1:11434";
  };
}