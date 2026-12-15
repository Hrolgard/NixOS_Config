{ inputs, ... }:
{
  imports = [ inputs.umbriel.homeModules.default ];

  # Entspricht examples/config.toml aus dem Umbriel-Repo (Branch main).
  # Auskommentierte Zeilen sind Beispiele, keine eingebauten Defaults.
  programs.umbriel = {
    enable = true;
    settings = {

      include = {
        files = [ ];
        optional.files = [ ];
      };

      general = {
        autostart = [ "noctalia" ];
        # xwayland = false;
        # xwayland_native_resolution = true;
        # xwayland_xsettings = false;
        # xwayland_primary_output = "DP-1";
        # nvidia_sync_workaround = false;
        # attach_modal_dialogs = false;
      };

      # events = {
      #   lid_close = "umbriel msg output-disable eDP-1";
      #   lid_open = "umbriel msg output-enable eDP-1";
      # };

      # screencast.disable_dynamic_confirmation = true;

      # Host-spezifische Output-Einstellungen liegen in home/hosts/<host>.nix

      appearance.blur.radius = 3;

      input = {
        keyboard.numlock_toggle = true;

        cursor = {
          hide_timeout_ms = 10000;
          # follows_focus = false;
          # hide_when_typing = false;
          # hide_on_touch = true;
        };

        drag_edge_scroll = {
          enabled = true;
          # trigger_zone = 30;
        };
      };

      # Achtung: Diese Tabelle ersetzt die eingebauten Keybinds komplett.
      keybinds = {
        # Anwendungen und Session
        "Mod+Return" = {
          action = "spawn kitty";
          repeat = false;
        };
        "Mod" = "spawn noctalia msg panel-toggle launcher";
        "Mod+Q" = {
          action = "window-close";
          repeat = false;
        };
        "Mod+Escape" = "session-quit";
        "Mod+Shift+Escape" = {
          action = "shortcuts-inhibit-toggle";
          allow_when_inhibited = true;
          repeat = false;
        };
        "Mod+odiaeresis" = "spawn noctalia msg panel-toggle session";

        # Medien-, Lautstärke- und Helligkeitstasten über Noctalia
        "XF86AudioRaiseVolume" = {
          action = "spawn noctalia msg volume-up";
          allow_when_locked = true;
        };
        "XF86AudioLowerVolume" = {
          action = "spawn noctalia msg volume-down";
          allow_when_locked = true;
        };
        "XF86AudioMute" = {
          action = "spawn noctalia msg volume-mute";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioPlay" = {
          action = "spawn noctalia msg media toggle";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioNext" = {
          action = "spawn noctalia msg media next";
          allow_when_locked = true;
        };
        "XF86AudioPrev" = {
          action = "spawn noctalia msg media previous";
          allow_when_locked = true;
        };
        "XF86MonBrightnessUp" = {
          action = "spawn noctalia msg brightness-up";
          allow_when_locked = true;
        };
        "XF86MonBrightnessDown" = {
          action = "spawn noctalia msg brightness-down";
          allow_when_locked = true;
        };

        # Fokus und Bewegung
        "Mod+Left" = "window-focus-left";
        "Mod+Down" = "window-focus-down";
        "Mod+Up" = "window-focus-up";
        "Mod+Right" = "window-focus-right";
        "Mod+H" = "window-focus-left";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+L" = "window-focus-right";
        "Mod+F1" = "window-focus-next";
        "Mod+Ctrl+Left" = "column-move-left";
        "Mod+Ctrl+Down" = "window-move-down";
        "Mod+Ctrl+Up" = "window-move-up";
        "Mod+Ctrl+Right" = "column-move-right";
        "Mod+Ctrl+H" = "column-move-left";
        "Mod+Ctrl+J" = "window-move-down";
        "Mod+Ctrl+K" = "window-move-up";
        "Mod+Ctrl+L" = "column-move-right";

        "Mod+WheelLeft" = "window-focus-left";
        "Mod+WheelRight" = "window-focus-right";
        "Mod+Ctrl+WheelLeft" = "column-move-left";
        "Mod+Ctrl+WheelRight" = "column-move-right";

        # Fensterzustand und Layout
        "Mod+T" = {
          action = "window-toggle-floating";
          repeat = false;
        };
        "Mod+Shift+T" = {
          action = "window-focus-switch-floating";
          repeat = false;
        };
        "Mod+P" = {
          action = "window-toggle-pinned";
          repeat = false;
        };
        "Mod+M" = {
          action = "window-toggle-maximize-to-edges";
          repeat = false;
        };
        "Mod+F" = {
          action = "window-toggle-fullscreen";
          repeat = false;
        };
        "Mod+Ctrl+F" = {
          action = "window-toggle-maximize";
          repeat = false;
        };
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";
        "Mod+Minus" = "window-modify-primary-extent -0.02";
        "Mod+Equal" = "window-modify-primary-extent +0.02";
        "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
        "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
        "Mod+Comma" = "window-consume-left";
        "Mod+Period" = "window-consume-right";
        "Mod+Ctrl+Comma" = "window-consume-from-left";
        "Mod+Ctrl+Period" = "window-consume-from-right";
        # Benötigt layout.mode = "dwindle":
        # "Mod+Alt+T" = "layout-toggle-split";
        "Mod+W" = {
          action = "column-toggle-tabbed";
          repeat = false;
        };
        "Mod+Alt+Right" = "column-focus-tab-next";
        "Mod+Alt+Left" = "column-focus-tab-previous";
        "Mod+O" = {
          action = "overview-toggle";
          repeat = false;
        };

        # Workspaces
        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";
        "Mod+Ctrl+1" = "window-move-to-workspace 1";
        "Mod+Ctrl+2" = "window-move-to-workspace 2";
        "Mod+Ctrl+3" = "window-move-to-workspace 3";
        "Mod+Ctrl+4" = "window-move-to-workspace 4";
        "Mod+Ctrl+5" = "window-move-to-workspace 5";
        "Mod+Ctrl+6" = "window-move-to-workspace 6";
        "Mod+Ctrl+7" = "window-move-to-workspace 7";
        "Mod+Ctrl+8" = "window-move-to-workspace 8";
        "Mod+Ctrl+9" = "window-move-to-workspace 9";
        "Mod+WheelDown" = "workspace-next";
        "Mod+WheelUp" = "workspace-previous";
        "Mod+Ctrl+WheelDown" = "column-move-to-workspace-next";
        "Mod+Ctrl+WheelUp" = "column-move-to-workspace-previous";

        "Mod+Page_Down" = "workspace-next";
        "Mod+Page_Up" = "workspace-previous";
        "Mod+Ctrl+Page_Down" = "column-move-to-workspace-next";
        "Mod+Ctrl+Page_Up" = "column-move-to-workspace-previous";

        # Scratchpad
        "Mod+Ctrl+Space" = {
          action = "window-move-to-scratchpad scratchpad-1";
          repeat = false;
        };
        "Mod+Space" = "scratchpad-toggle scratchpad-1";
        "Mod+Shift+Space" = {
          action = "window-restore-from-scratchpad scratchpad-1";
          repeat = false;
        };
        "Mod+Tab" = "scratchpad-focus-next scratchpad-1";

      };

      layout = {
        # mode = "scrolling"; # "scrolling", "dwindle", "master" oder "stacking"
        extent_presets = [
          0.333
          0.5
          0.667
          1.0
        ];
        # scrolling = {
        #   default_extent_fraction = 0.5;
        # };
        gap = 4;
      };

      scratchpad = [
        {
          name = "scratchpad-1";
          layout = {
            mode = "dwindle";
            dwindle = {
              preserve_split = false;
              new_toward_cursor = false;
            };
          };
        }
      ];
    };
  };
}
