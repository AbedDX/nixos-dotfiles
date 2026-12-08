{ config, lib, pkgs, ... }:

let
  cfg = config.workstation.displaylink;

in
{
  options.workstation.displaylink.enable =
    lib.mkEnableOption "DisplayLink support";

  config = lib.mkIf cfg.enable {

    nixpkgs.overlays = [
    (_final: prev: {
      displaylink = prev.displaylink.overrideAttrs (_old: {
        src = prev.requireFile {
          name = "displaylink-630.zip";
          url = "https://www.synaptics.com/products/displaylink-graphics/downloads/ubuntu";
          sha256 = "1670rhm39pqkmfy8kawwx3c79w7y6rd1pkhm698hq1i7fmn8asbj";
        };
      });
    })
  ];
      
    # required for DisplayLink
    services.xserver.videoDrivers = [ "displaylink" "modesetting" ];

  };
}
