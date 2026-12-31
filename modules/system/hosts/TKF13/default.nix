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

    ../../apps/steam.nix

    ../../services/networking/iwd.nix
    ../../../home-config/hosts/TKF13 ## Home Manager stuff
  ];

  lv426 = {
    
    desktop = {
      enable = true;
      niri.enable = true;
      noctalia.enable = true;
    };
    services = {
      greetd = {
        enable = true;
        default = "start-umbriel";
      };

      docker.enable = true;
    };

    system = {
      audio.enable = true;
      #secure_boot.enable = true;
    };

    # hoarding = {
    #   usenet.enable = true;
    #   #transmission.enable = true;
    #   downloadBaseDir = "/srv/hoarding";
    # };
  };

  services.gvfs.enable = true;

  networking.hostName = "TKF13";
  virtualisation.docker.storageDriver = lib.mkForce null;

  time.timeZone = lib.mkForce null;
  services.tzupdate.enable = true;

  fileSystems = {
    "/mnt/Projects" = {
      device = "10.100.1.12:/mnt/Hudson/Adam/Projects";
      fsType = "nfs";
      options = [ "x-systemd.automount" "noauto" ];
    };
  };
}
