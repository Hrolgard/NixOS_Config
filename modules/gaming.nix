{ config, pkgs, ... }:
{
  # NVIDIA-Grafiktreiber (proprietaer, stable branch)
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # Modesetting wird von Wayland/modernen Compositorn benoetigt
    modesetting.enable = true;

    # Aktuell empfohlene stabile Treiberversion (Production/Stable-Branch,
    # NICHT die neueste Beta/New-Feature-Version)
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    # Offene Kernel-Module (fuer Turing+ / Ampere, z.B. RTX 3080, offiziell
    # unterstuetzt und empfohlen)
    open = true;

    # Testweise deaktiviert; ggf. spaeter aktivieren, falls Suspend/Resume
    # Probleme macht oder gebraucht wird.
    powerManagement.enable = false;

    nvidiaSettings = true;
  };

  hardware.graphics = {
    extraPackages = [ pkgs.gamescope-wsi ];
    extraPackages32 = [ pkgs.pkgsi686Linux.gamescope-wsi ];
  };

  # Steam & proton ge
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    gamescopeSession = {
      enable = true;
      args = [
        "--hdr-enabled"
      ];
      env = {
        DXVK_HDR = "1";
        ENABLE_GAMESCOPE_WSI = "1";
        ENABLE_HDR_WSI = "1";
      };
    };
  };

  # gamemode
  programs.gamemode = {
    enable = true;
    settings.general.desiredgov = "performance";
  };

  #gamescope
  programs = {
    gamescope = {
      enable = true;
      capSysNice = false;
    };
  };

  # ProtonUp-QT & Lutris
  environment.systemPackages = with pkgs; [
    protonup-qt
    lutris
  ];
}
