{
  lib,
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
            keymaps = [
              {
                key = "<C-\\>";
                mode = "n";
                silent = true;
                action = "<cmd>ToggleTerm<CR>";
              }
              {
                key = "<C-\\>";
                mode = "t";
                silent = true;
                action = "<C-\\><C-n>";
              }
              {   
                key = "<leader>d";   
                mode = "n";
                silent = true;
                action = "<cmd>lua vim.diagnostic.open_float()<CR>"; 
              }
              {
                key = "<leader>c";
                mode = "n";
                silent = true;
                action = "<cmd>bp | bd #<CR>"; 
              }
            ];

            options = {
                shiftwidth = 4;
                smarttab = true;
            };

            statusline.lualine.enable = true;
            viAlias = true;
            vimAlias = true;

            languages = {
              enableTreesitter = true;
              markdown.enable = true;
            };

            filetree.nvimTree.enable = true;
            terminal.toggleterm.enable = true;
            telescope.enable = true;
            tabline.nvimBufferline.enable = true;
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
