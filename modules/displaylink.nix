{ config, lib, pkgs, ... }:

let
  cfg = config.workstation.displaylink;
in
{
  options.workstation.displaylink.enable =
    lib.mkEnableOption "DisplayLink support";

  config = lib.mkIf cfg.enable {
    services.xserver.videoDrivers = [ "displaylink" "modesetting" ];
    systemd.services.dlm.serviceConfig.TimeoutStopSec = "5s";
    systemd.services.sleep-actions.serviceConfig.TimeoutStartSec = "5s";
    systemd.services.post-boot.serviceConfig.TimeoutStopSec = "5s";
  };
}