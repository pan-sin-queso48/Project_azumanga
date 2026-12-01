-- Entrada (Teclado, Ratón y Touchpad)
hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 1,
        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Configuración de teclado español de España
hl.device({
    name = "sigmachip-usb-keyboard",
    kb_layout = "es",
})

-- Gestos
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

-- Configuración por dispositivo (ejemplo base)
hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})
