{config, lib, pkgs, ...}:
with lib;
{
  options.lv426.bundles.wayland_tiling.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable wayland_tiling bundle";
  };

  config = mkIf config.lv426.bundles.wayland_tiling.enable {
    home.packages = with pkgs; [
      wl-clipboard    # Clipboard
      imv             # Image Viewer
    ];

    programs.imv = {
      enable = true;
      settings = { ## https://manpages.ubuntu.com/manpages/lunar/man5/imv-x11.5.html
        options.overlay = true;
      };
    };
  };
}