{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kdePackages.kate
    kdePackages.okular
    pkgs.onlyoffice-desktopeditors
    pkgs.plex-desktop
    audacity
  ];

  programs.firefox.enable = true;
  programs.thunderbird.enable = true;
}
