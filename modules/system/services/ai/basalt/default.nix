{ config, lib, pkgs, ... }:

let
  cfg = config.lv426.services.ai.basalt;

  str = n: builtins.toString n;

  configFile = builtins.path {
    path = ./config.json;
  };
in
{
  options.lv426.services.ai.basalt = {
    enable = lib.mkEnableOption "Basalt inference engine";

    package = lib.mkPackageOption pkgs "basalt-llm" { };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      basalt-llm
    ];
    # systemd.services.basalt = {
    #   description = "Basalt inference engine";
    #   wantedBy = [ "multi-user.target" ];
    #   after = [ "network.target" ];
    #   serviceConfig = {
    #     Type = "simple";
    #     ExecStart = lib.escapeShellArgs (
    #       [ (lib.getExe cfg.package) " server --config ${configFile}
    #     );
    #     Restart = "on-failure";
    #     RestartSec = 3;
    #     StateDirectory = "basalt";
    #     WorkingDirectory = "/var/lib/basalt";
    #     KillMode = "mixed";
    #   };
    # };
  };
}