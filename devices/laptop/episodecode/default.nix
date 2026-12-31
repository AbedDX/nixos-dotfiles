{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../../../modules/baseline.nix # <-- shared config between laptop/desktop
    ../../../modules/flatpak.nix
    #../../../modules/niri.nix #     <-- niri environment
    ../../../modules/umbriel.nix
    #../../../modules/hypr.nix #     <-- hyprland environment
    #../../../modules/gnome.nix #    <-- gnome environemt
    #../../../modules/kde.nix
    #../../../modules/xfce.nix #    <-- xfce environment
    ../../../modules/nixvim.nix
    ../../../modules/packages.nix
    ../../../modules/yazi.nix
    ../../../modules/virtualization.nix
    ../../../modules/polkit.nix
    ../../../modules/displaylink.nix
    ../../../modules/zram.nix
  ];

  # hostname
  networking.hostName = "episodecode";
  boot.extraModprobeConfig = ''
  options snd_hda_intel power_save=0 power_save_controller=N
  '';

  nix.settings = {
    substituters = [
      "https://cache.nixos.org"
      "https://noctalia.cachix.org"
       "https://devenv.cachix.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
    ];
  };

  workstation = {
    baseline = {
      enable = true;              # enable baseline config
      packages = {
        tools = true;             # enable common suite of CLI tools
        dev = true;               # enable common langs/lang related tools
        apps = true;              # enable common desktop applications
      };
    }; 
    zram = {
      enable = true;              # enable zstd zram swap + sysctl tuning
      memoryPercent = 100;         # x zram pool = x% of RAM
    };
    nixvim.enable = true;         # enable nixvim configuration
    # niri.enable = false;           # change to a different profile if you want
    # kde.enable = false;
    polkit.enable = true;
    yazi.enable = true;           # yazi
    displaylink.enable = true;     # displaylink 
    virtualization.enable = true; # enable QEMU/KVM virtualization
    flatpak = {
      enable = true;
      onCalendar = "weekly";
      remotes = {
        flathub = "https://dl.flathub.org/repo/flathub.flatpakrepo";
        flatpark = "https://dl.flatpark.org/flatpark.flatpakrepo";
      };
      packages = [
        "flathub:app/app.zen_browser.zen//stable"
        "flathub:app/com.github.tchx84.Flatseal//stable"
        "flatpark:app/io.github.bherbruck.SolidCraft//stable"
        "flatpark:app/ai.storyteller.figcraft//stable"
        "flatpark:app/ai.storyteller.pdfcraft//stable"
        "flatpark:app/ai.storyteller.wordcraft//stable"
        "flatpark:app/ai.storyteller.deckcraft//stable"
        "flatpark:app/ai.storyteller.gridcraft//stable"
      ];
    };
  };
  

  # environments, switch to true as needed
  # workstation.hypr.enable = true;
  # workstation.gnome.enable = true;
  # workstation.kde.enable = true;
  # workstation.xfce.enable = true;
  workstation.umbriel.enable =true;

  services.fprintd.enable = true;

  systemd.services.micmute-led-off = {
    description = "Turn off micmute LED at boot";
    wantedBy = [ "multi-user.target" ];
    after = [ "sysinit.target" ];

    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.bash}/bin/bash -c 'echo 0 > /sys/class/leds/platform::micmute/brightness || true'";
    };
  };



  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };
  
  programs.steam.enable = true;

  environment.systemPackages = with pkgs; [
    gamescope
    v4l-utils
  ];
  
  programs.git = {
    enable = true;
    config = {
      user = {
        name = "AbedDX";
        email = "abbe_92@live.com";
      };
      init = {
        defaultBranch = "main";
      };
    };
  };
}

