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
  options.lv426.services.ollama.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable ollama";
  };

  config = mkIf config.lv426.services.ollama.enable {
    services.ollama = {
      enable = true;
      package = pkgs.ollama-cuda;
  
      loadModels = [
        # "qwen3.5:9b" # 8GB
        # "gpt-oss:20b" # 16GB
      ];
  
      environmentVariables = {
        # OLLAMA_CONTEXT_LENGTH = "8192"; # 8GB
        OLLAMA_CONTEXT_LENGTH = "65536"; # 16GB
        OLLAMA_KEEP_ALIVE = "30m"; # how long a model stays in VRAM when idle
      };
  
      host = "0.0.0.0";
      openFirewall = true;

      user = "ollama";
      group = "ollama";
    };

    services.open-webui = {
      enable = true;
      host = "0.0.0.0";
      port = 8080;
      openFirewall = true;
      environment = {
        OLLAMA_BASE_URL = "http://127.0.0.1:11434";
        ANONYMIZED_TELEMETRY = "False";
        DO_NOT_TRACK = "True";
        SCARF_NO_ANALYTICS = "True";
      };
    };
  };
}