{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/gaming.nix
    ../../modules/secureboot-lanzaboote.nix
    ../../modules/pro-audio.nix
  ];

  environment.systemPackages = with pkgs; [
    vkbasalt
    pkgsi686Linux.vkbasalt # für 32-Bit-Spiele
  ];
}
