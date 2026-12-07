{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/pro-audio.nix
  ];

  #enable bluetooth
  hardware.bluetooth.enable = true;
}
