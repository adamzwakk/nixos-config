{
  options,
  config,
  lib,
  pkgs,
  namespace,
  flake-inputs,
  ...
}:
let
  desktopFile = "nvim.desktop";
  mimeTypes = [ ## mime types nvim will default to
    "text/plain"
    "text/markdown"
    "text/csv"
    "text/x-python"
    "text/x-shellscript"
    "text/x-csrc"
    "text/x-c++src"
    "application/json"
    "application/xml"
  ];
  mimeList = lib.concatStringsSep ";" mimeTypes;
in
{
  imports = [ flake-inputs.nvf.homeModules.default ];
    
  programs.nvf = {
    enable = true;

    settings = {
        vim = {

            options = {
                shiftwidth = 4;
                smarttab = true;
            };

            statusline.lualine.enable = true;
            viAlias = true;
            vimAlias = true;

            languages = {
                enableTreesitter = true;
            };
        };
    };
  };

  stylix.targets.nvf = {
      enable = true;
      transparentBackground = true;
  };

  xdg.dataFile."applications/${desktopFile}".text = ''
    [Desktop Entry]
    Type=Application
    Name=Nvim
    GenericName=Text Editor
    Comment=Edit text files
    Exec=alacritty -e nvim %F
    Terminal=false
    Categories=TextEditor;Utility;
    MimeType=${mimeList};
  '';

  xdg.mimeApps = {
    enable = true;
    defaultApplications = lib.genAttrs mimeTypes (_: desktopFile);
  };

  home.sessionVariables = {
    EDITOR = lib.mkForce "nvim";
    VISUAL = lib.mkForce "nvim";
  };
}
