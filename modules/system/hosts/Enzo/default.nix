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
    ../../../home-config/hosts/Enzo ## Home Manager stuff
  ];

  lv426 = {
    services = {
      ai = {
        enable = true;
        comfyui.enable = true;
        ollama.enable = true;
        openwebui.enable = true;
        basalt = {
          enable = true;
          model = "/models/qwen4-35b-a3b.basalt";
          context = 32768;
        };
      };
      openssh.enable = true;
    };
  };

  boot = {
    kernelPackages = lib.mkForce pkgs.linuxPackages_latest;
    kernel.sysctl = {
      "vm.max_map_count" = 1048576;
      "vm.swappiness" = lib.mkForce 10;
    };
  };
  zramSwap = {
    enable = true;
    memoryPercent = 10;             # small safety net, not a crutch
  };
  powerManagement.cpuFreqGovernor = "performance";

  users.users.adam.openssh.authorizedKeys.keyFiles = [
    "${flake-inputs.self}/keys/id_zwakktower.pub"
  ];

  services.ollama = {
    environmentVariables = {
      OLLAMA_CONTEXT_LENGTH = "65536";
      OLLAMA_FLASH_ATTENTION = "1";          # big speedup, lower VRAM use
      OLLAMA_KV_CACHE_TYPE = "q8_0";         # halves KV cache VRAM vs f16
      OLLAMA_MAX_LOADED_MODELS = "1";         # or 2 if models are small enough
      OLLAMA_NUM_PARALLEL = "2";               # parallel request slots
    };
    loadModels = [
      "gpt-oss:20b"
      "qwen4:35b-a3b"
    ];
  };

  networking.hostName = "Enzo";
  virtualisation.docker.storageDriver = lib.mkForce null;
}
