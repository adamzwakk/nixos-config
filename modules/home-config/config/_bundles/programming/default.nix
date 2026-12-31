{config, lib, ...}:
with lib;
{
  options.lv426.bundles.programming.enable = mkOption {
    type = types.bool;
    default = false;
    description = "Whether to enable programming bundle";
  };

  config = mkIf config.lv426.bundles.programming.enable {
    programs.nvf.settings.vim = {
      lsp.enable = true;

      languages = {        
          css.enable = true;
          go.enable = true;
          html.enable = true;
          json.enable = true;
          nix.enable = true;
          python.enable = true;
          scss.enable = true;
      };
    };
  };
}