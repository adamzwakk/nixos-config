{ flake-inputs, pkgs, lib, config, lv426, ... }:
{
  sops.secrets = {
    "private_keys/adam" = {
      path = "${config.home.homeDirectory}/.ssh/id_ed25519";
    };
  };

  programs = {
    git = {
      settings = {
        pull.rebase = true;
        init.defaultBranch = "main";
        rebase.autoStash = true;

        github.user = "adamzwakk";

        user = {
          name = "adamzwakk";
          email = "adam@adamzwakk.com";
        };
      };
      lfs.enable = true;
    };
  };
}