{ flake-inputs, pkgs, lib, config, lv426, ... }:
{
  imports = [
    ../../config
  ];

  home-manager = {
    users.adam = {config, ...}: {
      imports = [../../users/adam];
      lv426 = {
        apps = {
          bitwarden.enable = true;
          browsers.firefox.enable = true;
          gimp.enable = true;
          mpv.enable = true;
        };
      };
    };
    users.tara = {config, ...}: {
      lv426 = {
        apps = {
          browsers.firefox.enable = true;
          gimp.enable = true;
          mpv.enable = true;
        };
      };
    };
  };
}