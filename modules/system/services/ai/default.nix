{
  options,
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./ollama.nix
    ./comfyui.nix
    ./openwebui.nix
  ];
}