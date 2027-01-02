{
  options,
  config,
  lib,
  pkgs,
  ...
}:
with lib;
{
  imports = [
    ./basalt
    ./ollama.nix
    ./comfyui.nix
    ./openwebui.nix
  ];

  options.lv426.services.ai.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable ai tools";
  };

  config = mkIf config.lv426.services.ai.enable {
    users.groups.models = { };

    ## Download a hf model with something like:
    # hf download jesdga/Qwen4-35B-A3B-Basalt Qwen4-35B-A3B-NVFP4.basalt --local-dir ./
    environment.systemPackages = with pkgs; [
      huggingface-cli
    ];
  };

}