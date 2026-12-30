{ config, pkgs, ... }:
{
  imports = [
    ../modules/reaper.nix
    ../modules/plex.nix
  ];

  home.packages = with pkgs; [
    btop-cuda
    protonup-qt
    lutris
  ];

  xdg.configFile."vkBasalt/AW2726DM-srgb.cube".source = ../modules/color/AW2726DM-srgb.cube;
  xdg.configFile."vkBasalt/vkBasalt.conf".text = ''
    effects = lut
    lutFile = ${config.xdg.configHome}/vkBasalt/AW2726DM-srgb.cube
    toggleKey = Home
  '';

  # Outputs sind maschinenspezifisch: Namen mit `umbriel outputs` ermitteln.
  programs.umbriel.settings.output."DP-1" = {
    mode = "2560x1440@239.970";
    #   position = [ 0 0 ];
    #   scale = 1.25;
    vrr = "fullscreen";
    direct_scanout = true;
    hdr = "on"; # "off", "on", "auto", "fullscreen"
    sdr_white = 170;
    sdr_transfer = "gamma22"; # oder "srgb"
    # color_profile = "edid"; # oder Pfad zu einer ICC-Datei
    # sdr_gamut = "srgb"; # oder "native"
  };
}
