{
  lib,
  config,
  pkgs,
  lv426,
  flake-inputs,
  ...
}:
{
  home-manager = {
    sharedModules = [
      flake-inputs.sops-nix.homeManagerModules.sops
      flake-inputs.stylix.homeModules.stylix
      flake-inputs.luciole.homeModules.default
      flake-inputs.umbriel.homeModules.default
      ./desktop
      ./apps
      ./services
      ./_bundles/programming
      ./_bundles/wayland_tiling
      ./gaming/doom
      # ./gaming/heroic
      ./gaming/quake
      ./gaming/emulation
      ../users
    ];
  };
}
