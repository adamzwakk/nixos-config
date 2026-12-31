{
  lib,
  config,
  pkgs,
  flake-inputs,
  ...
}:
{
  imports = [
    ../../config
  ];

  home-manager = {
    users.adam = {config, ...}: {
      imports = [../../users/adam];

      ## Only exists to load the base config stuff, though I guess we could add more stuff here later idk
    };
  };
}