-- Configuración General
hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 12,
        border_size = 2,

        col = {
            active_border = {
                colors = { "rgba(f7c8d9ff)", "rgba(d6c7ffff)" },
                angle = 45,
            },
            inactive_border = {
                colors = { "rgba(a2c4ecff)", "rgba(5c5470aa)" },
                angle = 10,
            },
        },

        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },
})

-- Decoración
hl.config({
    decoration = {
        rounding = 15,

        active_opacity = 1.00,
        inactive_opacity = 0.96,
        fullscreen_opacity = 1.00,

        shadow = {
            enabled = true,
            range = 18,
            render_power = 4,
            color = {
                colors = { "rgba(f7c8d9ff)", "rgba(d6c7ffff)" },
                angle = 45,
            },
        },

        blur = {
            enabled = true,
            size = 5,
            passes = 2,
            noise = 0.01,
            vibrancy = 0.15,
        },
    },
})

-- Layouts
hl.config({
    dwindle = {
        preserve_split = true,
        smart_split = false,
        smart_resizing = true,
    },

    master = {
        new_status = "master",
        mfact = 0.55,
    },
})

-- Animaciones
hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("azumanga_rebote", {
    type = "bezier",
    points = { { 0.34, 1.40 }, { 0.64, 1.00 } },
})

hl.curve("azumanga_suave", {
    type = "bezier",
    points = { { 0.22, 1.00 }, { 0.36, 1.00 } },
})

hl.curve("azumanga_rapido", {
    type = "bezier",
    points = { { 0.70, 0.00 }, { 0.84, 0.00 } },
})

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 10,
    bezier = "azumanga_suave",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 5.0,
    bezier = "azumanga_rebote",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 5.5,
    bezier = "azumanga_rebote",
    style = "popin 85%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 3.2,
    bezier = "azumanga_rapido",
    style = "popin 85%",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 2.8,
    bezier = "azumanga_suave",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 2.5,
    bezier = "azumanga_suave",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 2.8,
    bezier = "azumanga_suave",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 2.0,
    bezier = "azumanga_rapido",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 6.0,
    bezier = "azumanga_suave",
    style = "slidefadevert 18%",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 4.0,
    bezier = "azumanga_suave",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 3.8,
    bezier = "azumanga_rebote",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 2.5,
    bezier = "azumanga_rapido",
    style = "fade",
})
