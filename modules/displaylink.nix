{ config, lib, pkgs, ... }:

let
  cfg = config.workstation.displaylink;
in
{
  options.workstation.displaylink.enable =
    lib.mkEnableOption "DisplayLink support";

  config = lib.mkIf cfg.enable {
    services.xserver.videoDrivers = [ "displaylink" "modesetting" ];

    systemd.services.dlm = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig.TimeoutStopSec = "5s";
    };

    systemd.services.greetd = {
      wants = [ "dlm.service" ];
      after = [ "dlm.service" ];
    };
  };
}