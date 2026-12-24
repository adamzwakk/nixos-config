{
  config,
  pkgs,
  lib,
  flake-inputs,
  ...
}:
with lib;
{
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ]; # Needed even on a headless machine: this is what loads the driver.
  hardware.nvidia = {
    open = true;
    nvidiaPersistenced = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  environment.systemPackages = [ pkgs.nvtopPackages.nvidia ];
}