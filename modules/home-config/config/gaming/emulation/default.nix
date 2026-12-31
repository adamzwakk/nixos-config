{
  options,
  config,
  lib,
  pkgs,
  namespace,
  ...
}:
with lib;
{
  options.lv426.gaming.emulation.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable emulation";
  };

  config = mkIf config.lv426.gaming.emulation.enable {
    home.packages = with pkgs; [
      flips
      ryubing       # Switch Emulator
      igir          # ROM Manager
      (retroarch.withCores (cores: with cores; [ ## https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/emulators/libretro/cores
          parallel-n64
          snes9x
      ]))
    ];
  };
}