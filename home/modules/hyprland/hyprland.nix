{ pkgs, ... }:
# Remember to enabled Hyprland in the system config.
let
  # Switches the color mode (sdr / icc / hdr). hyprland.lua reads the state
  # file when it loads, so the script writes it and reloads the config.
  hyprColor = pkgs.writeShellScriptBin "hypr-color" ''
    mode="$1"
    case "$mode" in
      sdr|icc|hdr) ;;
      *)
        echo "usage: hypr-color sdr|icc|hdr" >&2
        exit 1
        ;;
    esac

    state="$HOME/.local/state/hypr-color-mode"
    mkdir -p "$(dirname "$state")"
    echo "$mode" > "$state"

    hyprctl reload
    ${pkgs.libnotify}/bin/notify-send "Hyprland" "Color mode: $mode" || true
  '';
in
{
  home.packages = with pkgs; [
    hyprColor

    # Helpers used by the keybinds in hyprland.lua
    grim # screenshots
    slurp # area selection
    wl-clipboard # wl-copy
    playerctl # media keys
    libnotify # notify-send
  ];

  # The mere existence of hyprland.lua switches Hyprland to the Lua config.
  # Hyprland itself is enabled on the system level (programs.hyprland.enable).
  xdg.configFile."hypr/hyprland.lua".source = ./hyprland.lua;

  # The ICC profile used by the "icc" mode is expected at
  # ~/.local/share/icc/AW2726DM-rtings.icm. It is already placed there by the
  # Zen browser module from your color correction guide. If you removed that,
  # add it back:
  #
  # home.file.".local/share/icc/AW2726DM-rtings.icm".source = ./AW2726DM-rtings.icm;
}
