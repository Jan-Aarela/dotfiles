-- vim: foldmethod=marker

-- ============================================================
--    ___          __   __              ____  ___  _______  ____
--   / _ \___ ___ / /__/ /____  ___    / __ \/ _ \/  _/ _ \/ __/
--  / // / -_|_-</  '_/ __/ _ \/ _ \  / /_/ / , _// // // / _/
-- /____/\__/___/_/\_\\__/\___/ .__/  \____/_/|_/___/____/___/
--                           /_/
-- ============================================================

-- See https://wiki.hypr.land/configuring/core/environment-variables/

local mainMod = "SUPER"

local function exec(cmd)
    return hl.dsp.exec_cmd(cmd)
end

hl.env("HYPRCURSOR_THEME", "hyprcursor_Dracula")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
-- hl.env("WLR_NO_HARDWARE_CURSORS","1")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")

hl.monitor({
    output = "DP-1",
    mode = "3440x1440@200",
    scale = "1",
    bitdepth = 8,
    supports_hdr = -1,

    -- VRR
    -- vrr = 2,

    -- -- HDR testing
    -- cm = "wide",
    -- supports_wide_color = 1,
    -- sdr_eotf = "default",
    -- sdrbrightness = 1.5,
    -- sdrsaturation = 1.25,
    --
    -- sdr_min_luminance = 0.1,
    -- sdr_max_luminance = 400,
    --
    -- min_luminance = 0,
    -- max_luminance = 400,
    -- max_avg_luminance = 400,
})

hl.config({
    decoration = {
        blur = {
            enabled = true,
            size = 1,
            passes = 1,
            vibrancy = 0.1696,
        },
    },

    group = {
        col = {
            border_active = "rgba(BD93F9FF)",
            border_inactive = "rgba(44475aff)",
        },

        groupbar = {
            font_size = 16,
            font_family = "JetBrainsMonoNL Nerd Font Mono",
            height = 20,
        },
    },

    animations = {
        enabled = true,
    },

    layout = {
        single_window_aspect_ratio = { 48, 38 },
    },

    cursor = {
        no_hardware_cursors = 1,
    },

    general = {
        gaps_in = 10,
        gaps_out = 20,

        border_size = 2,
    },
})

hl.on("hyprland.start", function()
    hl.exec_cmd("env MANGOHUD=1 steam -silent")
end)

hl.bind(
    mainMod .. " + i",
    exec([[hyprctl eval 'hl.monitor({ output = "DP-1", mode = "preferred", position = "0x0", scale = 1 })']])
)
