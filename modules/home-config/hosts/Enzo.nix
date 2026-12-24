{
  lib,
  config,
  pkgs,
  flake-inputs,
  ...
}:
{
  imports = [
    ../config
  ];

  ## Only exists to load the base config stuff, though I guess we could add more stuff here later idk

  home.stateVersion = "26.11";
}