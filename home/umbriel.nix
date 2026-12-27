{
  config,
  pkgs,
  lib,
  hostName,
  ...
}:
let
  umbrielConfig =
    if hostName == "episodecode" then
      ../config/umbriel/config.laptop.toml
    else
      ../config/umbriel/config.desktop.toml;
in
{
  gtk = {
    enable = true;
    theme = {
      name = "Tokyonight-Dark";
      package = pkgs.tokyonight-gtk-theme;
    };
    gtk4.theme = config.gtk.theme;
    iconTheme = {
      name = "Papirus";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraConfig = {
      "gtk-application-prefer-dark-theme" = true;
    };
    gtk4.extraConfig = {
      "gtk-application-prefer-dark-theme" = true;
    };
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "dev.noctalia.luciole.desktop" ];
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct";
    style.name = "Fusion";
  };

  xdg.configFile = {
    "gtk-3.0/settings.ini".force = true;
    "gtk-4.0/settings.ini".force = true;
    "gtk-4.0/gtk.css".force = true;

    "umbriel/config.toml".source = umbrielConfig;
    "ghostty/config".source = ../config/ghostty/tokyo-night.ghostty;
    "noctalia/settings.toml".source = ../config/noctalia/settings.toml;
    "luciole/config.toml".source = ../config/noctalia/luciole/config.toml;
    "noctalia/greeter/settings.toml".source = ../config/noctalia/greeter/settings.toml;
  };

  home.pointerCursor = {
    enable = true;
    name = "BreezeX-RosePine-Linux";
    package = pkgs.rose-pine-cursor;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  home.sessionVariables = {
    XCURSOR_THEME = "BreezeX-RosePine-Linux";
    XCURSOR_SIZE = "24";
    NIXOS_OZONE_WL = "1";
    ICON_THEME = "Papirus";
    QS_ICON_THEME = "Papirus";
  };
}