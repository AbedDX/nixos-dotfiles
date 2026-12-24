{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  cfg = config.workstation.umbriel;
in
{
  options.workstation.umbriel.enable = lib.mkEnableOption "Umbriel-based workstation environment with Noctalia Shell";

  config = lib.mkIf cfg.enable {
    programs.umbriel = {
      enable = true;
    };

    qt = {
      enable = true;
    };

    environment.systemPackages = with pkgs; [
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.noctalia-greeter.packages.${pkgs.stdenv.hostPlatform.system}.default

      tokyonight-gtk-theme
      swayimg
      rose-pine-cursor
      papirus-icon-theme
      fuzzel
      gpu-screen-recorder
      wl-clipboard
      libsForQt5.qt5ct
      mpvpaper
      gvfs
    ];

    services.greetd = {
      enable = true;
      settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --cmd umbriel";
        user = "greeter";
      };
       initial_session = {
         command = "umbriel";
         user = "abeddx";
       };
      };
    };
  };
}