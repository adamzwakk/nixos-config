{ config, lib, pkgs, ... }:

let
  cfg = config.lv426.services.ai.basalt;

  str = n: builtins.toString n;

  args =
    (lib.optionals (cfg.expertProfile != null) [ "--expert-profile" (toString cfg.expertProfile) ])
    ++ [ "--max-context" (str cfg.context) ]
    ++ (lib.optionals (cfg.kv != null) [ "--kv" cfg.kv ])
    ++ (lib.optionals (cfg.gpu != null) [ "--gpu" cfg.gpu ])
    ++ (lib.optionals (cfg.vramReserveMiB != null) [ "--vram-reserve-mib" (str cfg.vramReserveMiB) ])
    ++ (lib.optionals (cfg.ramReserveMiB != null) [ "--ram-reserve-mib" (str cfg.ramReserveMiB) ])
    ++ (lib.optionals (cfg.maxRunning != 1) [ "--max-running" (str cfg.maxRunning) ])
    ++ (lib.optionals (cfg.kvPool != null) [ "--kv-pool" cfg.kvPool ])
    ++ cfg.extraArgs;
in
{
  options.lv426.services.ai.basalt = {
    enable = lib.mkEnableOption "Basalt inference engine";

    package = lib.mkPackageOption pkgs "basalt-llm" { };

    model = lib.mkOption {
      type = lib.types.path;
      description = "Path to the .basalt model file.";
    };

    expertProfile = lib.mkOption {
      type = lib.types.nullOr lib.types.path;
      default = null;
      description = "Expert placement profile (data/profiles format). Null = the engine's own or the saved one.";
    };

    context = lib.mkOption {
      type = lib.types.ints.positive;
      default = 8192;
      description = "KV/state capacity (--max-context). Fixed at startup.";
    };

    kv = lib.mkOption {
      type = lib.types.nullOr (lib.types.enum [ "fp16" "int8" "nvfp4" "k8v4" "k8v5" "fp8" ]);
      default = null;
      description = "KV cache storage. Null = the model's reference default.";
    };

    gpu = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "GPUs to use, e.g. \"all\" or \"0,1\". Null = GPU 0 (engine default).";
    };

    vramReserveMiB = lib.mkOption {
      type = lib.types.nullOr lib.types.ints.positive;
      default = null;
      description = "VRAM left free on the primary GPU when --expert-cache auto sizes.";
    };

    ramReserveMiB = lib.mkOption {
      type = lib.types.nullOr lib.types.ints.positive;
      default = null;
      description = "RAM left free for the rest of the system (engine default 2048).";
    };

    maxRunning = lib.mkOption {
      type = lib.types.ints.positive;
      default = 1;
      description = "Concurrent requests in serve mode.";
    };

    kvPool = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "KV pool floor for models that support one (\"on\", \"full\", or a count like 300k).";
    };

    extraArgs = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      example = [ "--resident-experts" "--adapt-every" "4" ];
      description = "Any other flags, verbatim.";
    };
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
    #       [ (lib.getExe cfg.package) "--model" (toString cfg.model) "--serve" ] ++ args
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