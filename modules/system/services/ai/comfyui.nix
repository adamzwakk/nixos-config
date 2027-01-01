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
  options.lv426.services.ai.comfyui.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable comfyui";
  };

  config = mkIf config.lv426.services.ai.comfyui.enable {
    services.comfyui = {
      enable = true;
      dataDir = "/home/comfyui/comfyui-data";
      gpuSupport = "cuda";  # Enable NVIDIA GPU acceleration (recommended for most users)
      enableManager = true;  # Enable the built-in ComfyUI Manager
      port = 8188;
      listenAddress = "0.0.0.0";  # Use "0.0.0.0" for network access
      openFirewall = true;
      # extraArgs = [ "--lowvram" ];
    };
  };
}
