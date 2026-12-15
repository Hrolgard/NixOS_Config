{ pkgs, ... }:

{
  # 1. Main MPV Configuration
  programs.mpv = {
    enable = true;

    # Bundles the player with modern UI overlays
    package = pkgs.mpv.override {
      scripts = with pkgs.mpvScripts; [
        uosc # Modern, minimal UI overlay that scales cleanly on high-res HDR displays
        thumbfast # Seamless hover thumbnails for the video timeline
      ];
    };

    # Fully assembled optimal HDR + NVIDIA + Wayland profile
    config = {
      profile = "high-quality";

      # Video Presentation Pipe
      vo = "gpu-next"; # Mandated for proper Wayland HDR rendering
      gpu-api = "vulkan"; # Vulkan provides the best HDR presentation pipe
      gpu-context = "waylandvk"; # Explicitly forces Vulkan over Wayland for NVIDIA
      target-colorspace-hint = "yes"; # Instructs Umbriel to trigger native HDR output

      # NVIDIA Video Hardware Acceleration
      hwdec = "nvdec-copy"; # Highly stable decoder copy for HDR tone-mapping

      # Frame Pacing & Judder/Stutter Reduction
      video-sync = "display-resample"; # Syncs video frames dynamically to your monitor's refresh rate
      interpolation = "yes";
      tscale = "oversample";

      # YouTube Streaming Quality Adjustments
      ytdl-format = "bestvideo[bits-per-component=10]+bestaudio/bestvideo+bestaudio";
    };
  };
}
