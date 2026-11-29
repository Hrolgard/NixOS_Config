{ pkgs, ... }: {
  # List packages installed in system profile. To search, run:
  # $ nix search [regex]
  environment.systemPackages = with pkgs; [
    kdePackages.kate
    kdePackages.okular
    pkgs.onlyoffice-desktopeditors
    qt6.qtwayland
    xwayland
    xwayland-satellite
    pkgs.plex-desktop
    pkgs.htop
    pkgs.vkbasalt
    pkgs.pkgsi686Linux.vkbasalt # für 32-Bit-Spiele
  ];

  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland;xcb";
  };

  programs.firefox.enable = true;
  programs.thunderbird.enable = true;

  programs.niri.enable = true;
  programs.hyprland.enable = true;

  systemd.user.services.niri.enableDefaultPath = false;

}
