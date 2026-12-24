{
  pkgs,
  lib,
  config,
  flake-inputs,
  ...
}:
{
  imports = [
    # ./hardware-configuration.nix
    # ./disko-config.nix
    ../../_bundles/never-sleep.nix
    ../../_bundles/nvidia.nix
    
    ../../services/networking/networkmanager.nix
  ];

  lv426 = {
    services = {
      docker.enable = true;
      ollama.enable = true;
      openssh.enable = true;
    };
  };

  users.users.adam.openssh.authorizedKeys.keyFiles = [
    ${flake-inputs.self}/keys/id_zwakktower.pub
  ];

  networking.hostName = "Enzo";
  home-manager.users.adam = import "${flake-inputs.self}/modules/home-config/hosts/Enzo.nix";
  virtualisation.docker.storageDriver = lib.mkForce null;
}
