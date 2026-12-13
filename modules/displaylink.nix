{ config, lib, pkgs, ... }:

let
  cfg = config.workstation.displaylink;
in
{
  options.workstation.displaylink.enable =
    lib.mkEnableOption "DisplayLink support";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.displaylink ];
    services.xserver.videoDrivers = [ "displaylink" "modesetting" ];
  };
}
