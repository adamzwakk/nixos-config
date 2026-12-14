{
  lib,
  config,
  pkgs,
  lv426,
  ...
}:
with lib;
{
  config.programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };
}