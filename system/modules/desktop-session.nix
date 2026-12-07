{ inputs, ... }:
{
  # List packages installed in system profile. To search, run:
  # $ nix search [regex]

  imports = [ inputs.umbriel.nixosModules.default ];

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

  programs.niri.enable = true;
  programs.umbriel.enable = true;

  systemd.user.services.niri.enableDefaultPath = false;
}
