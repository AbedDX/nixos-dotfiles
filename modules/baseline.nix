# Note that baseline packages are now in ./packages.nix, and nested into the workstation.baseline module
{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  cfg = config.workstation.baseline;
in
{
  options.workstation.baseline.enable = lib.mkEnableOption "Baseline workstation configuration";

  config = lib.mkIf cfg.enable {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    nixpkgs.config.allowUnfree = true;
    environment.sessionVariables = {
    NIXPKGS_ALLOW_UNFREE = "1";
    };

    boot = {
      loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };
      kernelPackages = pkgs.linuxPackages_latest;
      kernelModules = [ "uvcvideo" ];
    };

    systemd.paths.clean-boot-label = {
      wantedBy = [ "multi-user.target" ];
      pathConfig = {
        PathChanged = "/boot/loader/entries";
        TriggerLimitIntervalSec = "0";
      };
    };

    systemd.services.clean-boot-label = {
      wantedBy = [ "multi-user.target" ];
      after = [ "local-fs.target" "boot.mount" ];
      serviceConfig = {
        Type = "oneshot";
        ExecStart = pkgs.writeShellScript "clean-boot-label" ''
          shopt -s nullglob
          files=(/boot/loader/entries/nixos-*.conf)
          if [ "''${#files[@]}" -eq 1 ]; then
            ${pkgs.gnused}/bin/sed -i -e 's/^title .*/title NixOS/' -e '/^version /d' "''${files[0]}"
          fi
        '';
      };
    };

    hardware.enableAllFirmware = true;
    hardware.enableRedistributableFirmware = true;

    networking.networkmanager.enable = true;

    nix ={
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
        };
      settings.auto-optimise-store = true;
    };

    time.timeZone = "Europe/Helsinki";

    i18n.defaultLocale = "en_US.UTF-8";
    console = {
      font = "Lat2-Terminus16";
      keyMap = "fi";
    };

    services.xserver.xkb = {
      layout = "fi";
      variant = "";
    };

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "fi_FI.UTF-8";
      LC_IDENTIFICATION = "fi_FI.UTF-8";
      LC_MEASUREMENT = "fi_FI.UTF-8";
      LC_MONETARY = "fi_FI.UTF-8";
      LC_NAME = "fi_FI.UTF-8";
      LC_NUMERIC = "fi_FI.UTF-8";
      LC_PAPER = "fi_FI.UTF-8";
      LC_TELEPHONE = "fi_FI.UTF-8";
      LC_TIME= "en_US.UTF-8";
    };

    users.users.abeddx = {
      isNormalUser = true;
      shell = pkgs.zsh;
      extraGroups = [
        "wheel"
        "networkmanager"
        "input"
        "sound"
        "video"
        "audio"
        "libvirtd"
        "borg"
      ];
    };

    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
      settings = {
        General = {
          Experimental = true;
          FastConnectable = false;
        };
        Policy = {
          AutoEnable = false;
        };
      };
    };

    fonts = {
      enableDefaultPackages = true;
      packages = with pkgs; [
        nerd-fonts.jetbrains-mono
        inter
      ];
      fontconfig = {
        enable = true;
        defaultFonts = {
          sansSerif = [
            "Inter"
            "Noto Sans"
          ];
          serif = [ "Noto Serif" ];
          monospace = [ "JetBrainsMono Nerd Font" ];
        };
      };
      fontDir.enable = true;
    };

    programs.dconf.enable = true;

    programs.zsh.enable = true;
    environment.pathsToLink = [ "/share/zsh" ];

    services = {
      tailscale = {
        enable = true;
        package = inputs.tailscale.legacyPackages.${pkgs.stdenv.hostPlatform.system}.tailscale;
      };
      pcscd.enable = true; # yubikey dep
      libinput.enable = true;
      upower.enable = true;
      power-profiles-daemon.enable = true;
      pipewire = {
        enable = true;
        pulse.enable = true;
        alsa.enable = true;
      };
    };
    security.rtkit.enable = true;
    
    xdg.portal.enable = true;
    xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

    system.stateVersion = "26.11";
  };
}
