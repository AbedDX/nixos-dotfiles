{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  cfg = config.workstation.niri;
in
{
  imports = [
    inputs.noctalia-greeter.nixosModules.default
  ];

  options.workstation.niri.enable = lib.mkEnableOption "Niri-based workstation environment with Noctalia Shell";

  config = lib.mkIf cfg.enable {
    programs.niri = {
      enable = true;
      package = pkgs.niri.overrideAttrs (old: {
        postFixup = (old.postFixup or "") + ''
          if [ -f "$out/bin/niri-session" ]; then
            substituteInPlace "$out/bin/niri-session" \
              --replace-warn \
                "systemctl --user import-environment" \
                "systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP XDG_SEAT XDG_VTNR 2>/dev/null"
          fi
        '';
      });
    };

    qt = {
      enable = true;
    };

    environment.systemPackages = with pkgs; [
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.noctalia-greeter.packages.${pkgs.stdenv.hostPlatform.system}.default

      xwayland-satellite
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
        session.default = "niri";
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
            fill_mode = "crop";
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

        output = {
          use_synced_settings = true;
        };

        idle.timeout = 300;
      };
    };
  };
}