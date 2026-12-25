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
  options.lv426.services.comfyui.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable comfyui";
  };

  config = mkIf config.lv426.services.comfyui.enable {
    environment.systemPackages = with pkgs; [
      comfy-ui-cuda
    ];

    users.users.comfyui = {
      isSystemUser = true;
      group = "comfyui";
      home = "/var/lib/comfyui";
      createHome = true;
      # Required for GPU access (NVIDIA / AMD / Intel)
      extraGroups = [ "video" "render" ];
    };
    users.groups.comfyui = {};

    # Open port 8188 on your local network
    networking.firewall.allowedTCPPorts = [ 8188 ];

    systemd.services.comfyui = {
      description = "ComfyUI Background Service";
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];

      serviceConfig = {
        User = "comfyui";
        Group = "comfyui";
        WorkingDirectory = "/var/lib/comfyui";
        StateDirectory = "comfyui";
        Restart = "on-failure";
        RestartSec = "5s";

        # Swap `pkgs.comfy-ui-cuda` for `comfy-ui-rocm`, `comfy-ui-xpu`, or `comfy-ui` as needed
        ExecStart = "${pkgs.comfy-ui-cuda}/bin/comfy-ui --listen 0.0.0.0 --port 8188 --base-directory /var/lib/comfyui";
      };
    };
  };
}