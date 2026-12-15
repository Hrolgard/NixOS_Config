{ ... }:
{
  #Home definitions
  home.username = "hrolgard";
  home.homeDirectory = "/home/hrolgard";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  #imports
  imports = [
    ./modules/apps/base.nix
    ./modules/apps/desktop-apps.nix
    ./modules/apps/default-apps.nix

    ./modules/kitty.nix
    ./modules/zen.nix
    ./modules/noctalia.nix

    ./modules/dev/git.nix
    ./modules/dev/vscode

    ./modules/plasma.nix
    ./modules/theme.nix

    ./modules/yazi.nix
    ./modules/neovim/neovim.nix

    #./modules/craftapps.nix
    # ./modules/hyprland/hyprland.nix
    ./modules/umbriel.nix
    ./modules/mpv.nix
  ];

  #Niri Configuration
  xdg.configFile."niri/config.kdl".source = ./modules/niri-configuration.kdl;

  programs.fuzzel.enable = true; # Super+D in the default setting (app launcher)
  programs.fish.enable = true; # Shell

  # wayland.windowManager.hyprland.systemd.enable = false;
}
