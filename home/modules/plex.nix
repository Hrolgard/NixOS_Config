{ pkgs, ... }:

{
  home.packages = [ pkgs.plex-mpv-shim ];

  # Same HDR output setup as mpv.nix, for the shim's own mpv instance.
  # Path is my best understanding of where the shim reads its mpv config;
  # check ~/.config/plex-mpv-shim/ after the first run.
  xdg.configFile."plex-mpv-shim/mpv.conf".text = ''
    vo=gpu-next
    gpu-api=vulkan
    gpu-context=waylandvk
    target-colorspace-hint=yes
    hwdec=nvdec-copy
  '';
}
