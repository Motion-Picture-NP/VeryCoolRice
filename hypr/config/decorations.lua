-- Look and feel configuration

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 8,
        border_size = 2,
        extend_border_grab_area = 10,
        resize_on_border = true,
        col = {
            active_border = {
                colors = { ARCHLGREEN, ARCHDGREEN },
                angle = 45,
            },
            inactive_border = ARCHGRAY,
        },
    },
    group = {
        col = {
            border_active = ARCHLBLUE,
            border_inactive = ARCHGRAY,
            border_locked_active = ARCHDBLUE,
            border_locked_inactive = ARCHGRAY,
        },
        groupbar = {
            col = {
                active = ARCHLGREEN,
                inactive = ARCHGRAY,
                locked_active = ARCHDBLUE,
                locked_inactive = ARCHGRAY,
            },
        },
    },
    decoration = {
        dim_special = 0.3,
        rounding = 10,
        active_opacity = 0.9,
        inactive_opacity = 0.9,
        fullscreen_opacity = 1,
        blur = {
            enabled = true,
  	    size = 8,
            passes = 3,
            special = true,
	    ignore_opacity = false
        },
    },
})

