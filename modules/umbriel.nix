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

    services.displayManager.noctalia-greeter = {
      enable = true;
      package = inputs.noctalia-greeter.packages.${pkgs.stdenv.hostPlatform.system}.default;
      passwordlessSyncUsers = [ "abeddx" ];
      settings = {
        session.default = "umbriel";
        user.default = "abeddx";
        appearance = {
          scheme = "Synced";
          theme_mode = "dark";
          hide_logo = true;
        };
        clock = {
          enabled = true;
          position = "top-center";
          time_font_size = 48;
          date_font_size = 14;
        };
        cursor = {
          theme = "BreezeX-RosePine-Linux";
          size = 24;
          path = pkgs.rose-pine-cursor;
        };
        keyboard = {
          layout = config.services.xserver.xkb.layout;
          variant = config.services.xserver.xkb.variant;
        };
        output.use_synced_settings = true;
      };
    };
  };
}