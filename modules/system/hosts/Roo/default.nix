{
  pkgs,
  lib,
  flake-inputs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ./disko-config.nix

    ../../services/networking/iwd.nix
    ../../../home-config/hosts/Roo ## Home Manager stuff
  ];

  lv426 = {
    desktop = {
      enable = true;
      kde.enable = true;
    };
    services.sddm.enable = true;
    system = {
      audio.enable = true;
      #secure_boot.enable = true;
    };
  };

  users.users.tara = {
    isNormalUser = true;
    initialPassword = "password";
    shell = pkgs.bash;
    extraGroups = [
      "video"
      "kvm"
      "media"
    ] 
    ++ lib.optionals config.networking.networkmanager.enable [
      "networkmanager"
    ];
  };

  services.gvfs.enable = true;
  networking.hostName = "Roo";

  time.timeZone = lib.mkForce null;
  services.tzupdate.enable = true;
}
