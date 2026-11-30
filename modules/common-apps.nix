{ inputs, pkgs, ... }: {
  # List packages installed in system profile. To search, run:
  # $ nix search [regex]

  imports = [ inputs.umbriel.nixosModules.default ];

  environment.systemPackages = with pkgs; [
    kdePackages.kate
    kdePackages.okular
    pkgs.onlyoffice-desktopeditors
    qt6.qtwayland
    xwayland-satellite
    pkgs.plex-desktop
    pkgs.htop
  ];

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  programs.xwayland.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  # sddm = false, because I use the noctalia greeter
  services.displayManager.sddm.enable = false;
  services.desktopManager.plasma6.enable = true;

  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland;xcb";
  };

  programs.firefox.enable = true;
  programs.thunderbird.enable = true;

  programs.niri.enable = true;
  programs.umbriel.enable = true;

  systemd.user.services.niri.enableDefaultPath = false;

}
