{
  inputs,
  config,
  pkgs,
  ...
}:
{
  imports = [ ./gamemode.nix ];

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
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      nvidia-vaapi-driver # Bridges VA-API requests directly to NVDEC
      libvdpau-va-gl
    ];
  };

  # Steam & proton ge
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
      #inputs.proton-cachyos.packages.${pkgs.stdenv.hostPlatform.system}.proton-cachyos-v3
    ];
  };

  #gamescope
  programs = {
    gamescope = {
      enable = true;
      capSysNice = true;
    };
  };

  # Add the WSI driver layer directly to system packages so your NVIDIA driver can see it
  environment.systemPackages = with pkgs; [
    gamescope-wsi
  ];
}
