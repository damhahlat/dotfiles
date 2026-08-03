-- Window spacing, borders, and decoration.
hl.config({
    general = {
        gaps_in = 8,
        gaps_out = 12,
        border_size = 1,
        col = {
            active_border = {
                colors = { "rgba(5f5f5fff)" },
            },
            inactive_border = "rgba(242424ff)",
        },
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 6,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = false,
        },
        blur = {
            enabled = true,
            size = 5,
            passes = 2,
            vibrancy = 0.12,
        },
    },

    animations = { enabled = true },
})
