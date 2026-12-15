{
  options,
  lib,
  ...
}:
{
  imports = [
    ./hyprland
    ./kde
    ./niri
    ./noctalia
  ];

  options.lv426.desktop.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Whether to enable desktop";
  };
}