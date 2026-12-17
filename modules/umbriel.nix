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

        # Declarative Noctalia Greeter (/var/lib/noctalia-greeter/greeter.toml)
    services.displayManager.noctalia-greeter = {
      enable = true;
      passwordlessSyncUsers = [ "abeddx" ];
      settings = {
        session.default = "umbriel";
        user.default = "abeddx";

        appearance = {
          scheme = "Synced";
          theme_mode = "dark";
          password_style = "default";
          hide_logo = true;
          power_buttons_position = "bottom-right";
          scheme_selector_position = "top-right";
          wallpaper = {
            fill_color = "#000000";
            fill_mode = "fit";
          };
        };

        clock = {
          enabled = true;
          position = "above-panel";
          time_format = "{:%H:%M}";
          date_format = "%A, %x";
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
          numlock = false;
        };

        idle.timeout = 300;
      };
    };
    security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
    if (action.id == "org.noctalia.greeter.sync-appearance" && subject.user == "abeddx") {
      return polkit.Result.YES;
      }
      });
    '';
  };
}