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

    users.users.basalt = {
      isSystemUser = true;
      group = "basalt";
      home = "/var/lib/basalt";
      createHome = false;  # StateDirectory handles it
      extraGroups = [ "models" ];
    };
    users.groups.basalt = { };

    systemd.services.basalt = {
      description = "Basalt inference engine";
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${lib.getExe cfg.package} serve --config ${configFile}";
        Restart = "on-failure";
        RestartSec = 3;

        User = "basalt";
        Group = "basalt";
        StateDirectory = "basalt";
        WorkingDirectory = "/var/lib/basalt";

        LimitMEMLOCK = "infinity";

        MemoryDenyWriteExecute = false;
        OOMPolicy = "stop";
        KillMode = "control-group";
        TimeoutStopSec = 60;  # let it finish/close cleanly before SIGKILL
      };
    };
  };
}