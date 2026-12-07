{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/gaming.nix
    ../../modules/secureboot_lanzaboote.nix
    ../../modules/audio_production.nix
  ];

  environment.systemPackages = with pkgs; [
    vkbasalt
    pkgsi686Linux.vkbasalt # für 32-Bit-Spiele
  ];

  # programs.hyprland.enable = true;
}
