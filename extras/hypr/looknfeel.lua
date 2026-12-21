-- Anik look and feel for Omarchy / Hyprland: Soft Amethyst gradient borders,
-- quick pop-in animations, and Apple liquid-glass frosted blur on shell overlays.

hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 2,
        resize_on_border = true,
        -- Soft Amethyst & Lavender active window border gradient.
        col = {
            active_border = { colors = { "rgba(f5f0ffff)", "rgba(a78bfaee)", "rgba(8b5cf6ee)" }, angle = 45 },
        },
        -- layout = "scrolling",
    },

    decoration = {
        --rounding = 12,

        dim_inactive = true,
        dim_strength = 0.06,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = { enabled = false },
        -- Blur applies strictly to layer-shell overlays (bar, notifications,
        -- Caelestia drawers, and Omarchy panels); windows opt out below.
        blur = {
            enabled = true,
            size = 8,
            passes = 3,
            new_optimizations = true,
            xray = false,
            contrast = 1.04,
            brightness = 0.85,
            noise = 0.012,
            vibrancy = 0.52,
            vibrancy_darkness = 0.45,
            popups = true,
        },
    },

    misc = {
        disable_hyprland_logo = true,
        animate_manual_resizes = false,
        animate_mouse_windowdragging = false,
        focus_on_activate = false,
    },
})

-- Quick start, smooth finish
hl.curve("easeOutQuint", {
    type = "bezier",
    points = { { 0.22, 1.00 }, { 0.36, 1.00 } },
})

-- Smooth fades
hl.curve("smoothFade", {
    type = "bezier",
    points = { { 0.25, 0.10 }, { 0.25, 1.00 } },
})

-- Linear curve for quick closing
hl.curve("linear", {
    type = "bezier",
    points = { { 0.00, 0.00 }, { 1.00, 1.00 } },
})

-- Window animations
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint",
    style = "popin 90%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.5,
    bezier = "linear",
    style = "popin 90%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint",
})

-- Fades and focus changes
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 2,
    bezier = "smoothFade",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 1.5,
    bezier = "smoothFade",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 1.2,
    bezier = "linear",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 2,
    bezier = "smoothFade",
})

-- Launcher and popup layers
hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 2.5,
    bezier = "easeOutQuint",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 1.2,
    bezier = "linear",
    style = "fade",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 1.5,
    bezier = "smoothFade",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 1.2,
    bezier = "linear",
})

-- Active border transition
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 2,
    bezier = "smoothFade",
})

hl.animation({
    leaf = "borderangle",
    enabled = false,
})

-- Workspace transitions
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2.5,
    bezier = "easeOutQuint",
    style = "slidefade 10%",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 2.5,
    bezier = "easeOutQuint",
    style = "slidefadevert 12%",
})

-- Frosted-glass overlays: blur only shell layers, never application windows.
o.window(".*", { no_blur = true })
hl.layer_rule({ match = { namespace = "omarchy-bar" }, blur = true, ignore_alpha = 0.3 })
hl.layer_rule({ match = { namespace = "omarchy-notifications" }, blur = true, ignore_alpha = 0.2 })
hl.layer_rule({ match = { namespace = "^anik-caelestia-shell$" }, blur = true, ignore_alpha = 0.12 })
for _, ns in ipairs({
    "omarchy-menu",
    "omarchy-clipboard",
    "omarchy-emojis",
    "omarchy-osd",
    "omarchy-polkit",
    "omarchy-reminders",
    "omarchy-keyboard-panel",
    "omarchy-network-qr",
}) do
    hl.layer_rule({ match = { namespace = "^" .. ns .. "$" }, blur = true, ignore_alpha = 0.15 })
end
