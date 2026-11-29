-- Hyprland config (Lua, Hyprland 0.55+)
-- Setup: Alienware AW2726DM (QD-OLED) on DP-1, kitty, fuzzel, Noctalia.
-- Reference: https://wiki.hypr.land/configuring/

local home = os.getenv("HOME")

------------------
---- MONITORS ----
------------------
-- Color modes, switched with SUPER+F9 / F10 / F11 (script: hypr-color):
--   sdr  Compositor maps sRGB to the panel gamut (EDID primaries, gamma 2.2).
--        Fullscreen apps can still switch to HDR automatically (render.cm_auto_hdr).
--   icc  RTINGS ICC profile applied by the compositor. Incompatible with HDR.
--   hdr  HDR (PQ, wide gamut) on the whole desktop.
-- hypr-color writes the mode to a state file and reloads the config.
local monitor_name = "DP-1"
local icc_profile = home .. "/.local/share/icc/AW2726DM-rtings.icm"

local function read_color_mode()
    local f = io.open(home .. "/.local/state/hypr-color-mode", "r")
    if not f then
        return "sdr"
    end
    local mode = f:read("*l")
    f:close()
    if mode == "icc" or mode == "hdr" then
        return mode
    end
    return "sdr"
end

local color_mode = read_color_mode()

-- Fallback rule for any other output
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

local monitor = {
    output = monitor_name,
    -- Black screen? Use a fixed mode, e.g. "2560x1440@144"
    mode = "highrr",
    position = "0x0",
    scale = 1,
    -- 10 bit is needed for wide gamut handling
    bitdepth = 10,
}

if color_mode == "icc" then
    monitor.icc = icc_profile
elseif color_mode == "hdr" then
    monitor.cm = "hdr"
    monitor.sdrbrightness = 1.0
    monitor.sdrsaturation = 1.0
    monitor.sdr_min_luminance = 0.005
    monitor.sdr_max_luminance = 203
else
    -- "edid" uses the primaries from the monitor's EDID. If colors look off,
    -- try "dp3" or "dcip3" instead.
    monitor.cm = "edid"
    monitor.sdr_eotf = "gamma22"
end

hl.monitor(monitor)

hl.config({
    render = {
        -- Switch to HDR while an HDR-capable app is fullscreen (not in icc mode)
        cm_auto_hdr = 1,
    },
})

---------------------
---- MY PROGRAMS ----
---------------------
local terminal = "kitty"
local menu = "fuzzel"

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
        col = {
            active_border = "rgba(7fc8ffee)",
            inactive_border = "rgba(59595955)",
        },
        resize_on_border = false,
        allow_tearing = false,
        -- "scrolling" is the closest to niri; use "dwindle" for classic tiling
        layout = "scrolling",
    },

    decoration = {
        rounding = 10,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },

        -- Blurs whatever is behind transparent windows (your kitty at 85% opacity)
        blur = {
            enabled = true,
            size = 5,
            passes = 2,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

hl.config({
    misc = {
        -- Noctalia manages the wallpaper
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },
})

---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout = "de",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 1,
        sensitivity = 0,
    },
})

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"

-- Programs (same keys as niri)
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))

-- Windows
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

-- Exit Hyprland
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.exit()'"))

-- Color modes (see top of the file)
hl.bind(mainMod .. " + F9", hl.dsp.exec_cmd("hypr-color sdr"))
hl.bind(mainMod .. " + F10", hl.dsp.exec_cmd("hypr-color icc"))
hl.bind(mainMod .. " + F11", hl.dsp.exec_cmd("hypr-color hdr"))

-- Move focus (arrow keys and vim keys, like niri)
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Workspaces: SUPER + [0-9] switches, SUPER + SHIFT + [0-9] moves the window
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with the mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Screenshot: select an area, copy it to the clipboard (needs grim, slurp, wl-clipboard)
hl.bind("Print", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))

-- Volume and media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
-- Ignore maximize requests from all apps
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})
