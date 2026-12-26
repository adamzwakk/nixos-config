{
  pkgs,
  lib,
  config,
  flake-inputs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ./disko-config.nix
    ../../_bundles/never-sleep.nix
    ../../_bundles/nvidia.nix
    
    ../../services/networking/networkmanager.nix
  ];

  lv426 = {
    services = {
      comfyui.enable = true;
      docker.enable = true;
      ollama.enable = true;
      openssh.enable = true;
    };
  };

  boot.kernelPackages = lib.mkForce pkgs.linuxPackages_latest;

  users.users.adam.openssh.authorizedKeys.keyFiles = [
    "${flake-inputs.self}/keys/id_zwakktower.pub"
  ];

  services.ollama = {
    environmentVariables.OLLAMA_CONTEXT_LENGTH = "65536";
    loadModels = [
      "gpt-oss:20b"
      # "gemma4:12b-it-qat"
      # "qwen3:14b"
    ];
  };

  networking.hostName = "Enzo";
  home-manager.users.adam = import "${flake-inputs.self}/modules/home-config/hosts/Enzo.nix";
  virtualisation.docker.storageDriver = lib.mkForce null;
}
