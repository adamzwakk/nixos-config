{
  config,
  lib,
  pkgs,
  inputs,
  nmEnabled,
  lv426,
  flake-inputs,
  ...
}:
with lib;
let
  defaults = builtins.fromTOML(builtins.readFile "${config.programs.umbriel.package}/share/umbriel/config.toml");
  baseConfig = defaults // {
    keybinds = removeAttrs defaults.keybinds [ "Mod" "Mod+Q" "Mod+T" ]; ## Disables from default config
  };
  floatingClasses = [
    "steam"
    "discord"
    "bitwarden"
    "filezilla"
    "zdl"
    "uzdoom"
    "ironwail"
    "mpv"
    "sm64.*"
    "com.saivert.pwvucontrol"
  ];
  startupPrograms = [
    "noctaclia"
  ]
  ++ lib.optionals nmEnabled [ ## Only include nm applet if we're actually using networkmanager
    "${pkgs.networkmanagerapplet}/bin/nm-applet --indicator"
  ];
in
{
  config = mkIf lv426.desktop.noctalia.enable {

    programs.noctalia = {
      enable = true;

      settings = { # This may also be a string or path to a .toml file.
        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Catppuccin";
        };

        shell.screenshot = {
          save_to_file = false;
          copy_to_clipboard = true;
        };

        wallpaper = {
          enabled = true;
        };
      };
    };

    programs.luciole = {
      enable = true;
      settings = {
        browser = {
          view_mode = "grid";
          show_hidden = false;
        };
      };
    };

    programs.umbriel = {
      enable = true;
      settings = lib.recursiveUpdate baseConfig {
        input.focus.follows_mouse = "always"; ## Focus follows mouse (default sloppy)
        general.autostart = startupPrograms;
        layout.gap = 16;
        keybinds = {
          "Mod+Return" = "spawn alacritty";
          "Mod+Shift+Q" = "window-close";
          "Mod+Shift+F" = "window-toggle-floating";
          "Mod+D" = "spawn noctalia msg panel-toggle launcher";
          "Mod+E" = "spawn luciole";
          "Mod+Shift+E" = "session-quit";
          "Mod+Shift+L" = "spawn noctalia msg session lock";
          "Mod+Shift+M" = "spawn ${config.home.homeDirectory}/.local/bin/mpv/open-url.sh";
          "Mod+Shift+S" = "spawn noctalia msg screenshot-region";
          "Mod+Shift+Slash" = "cheatsheet-toggle";
        };
        window_rule = [
          {
            match.app_id = map (id: "^${lib.escapeRegex id}$") floatingClasses;
            default_floating = true;
          }
        ];
      };
    };
  };
}
