-- ##################################################
-- Reglas de Ventanas (Window Rules)
-- ##################################################

-- 1. mpv: siempre opaco y sin suspender pantalla
hl.window_rule({
    match = { class = "^(mpv)$" },
               opacity = "1.0 1.0",
               idle_inhibit = "focus",
})

-- 2. kitty: transparencia + blur
hl.window_rule({
    match = { class = "^(kitty)$" },
               opacity = "0.94 0.88",
})

-- 3. Steam: ventana principal en escritorio 5 y secundarias flotantes
hl.window_rule({
    match = { class = "^(steam)$" },
               workspace = 5,
})

hl.window_rule({
    match = {
        class = "^(steam)$",
               title = "^(?!Steam$).*",
    },
    float = true,
    center = true,
})

-- 4. Ventanas emergentes y cuadros de diálogo
hl.window_rule({
    match = {
        title = "^(Abrir archivo|Guardar archivo|Open File|Save File|Save As|Select Files|Seleccionar archivos|Confirmar|Propiedades|Properties).*",
    },
    float = true,
    center = true,
})

hl.window_rule({
    match = {
        class = "^(xdg-desktop-portal-gtk|xdg-desktop-portal-kde|org\\.kde\\.polkit-kde-authentication-agent-1)$",
    },
    float = true,
    center = true,
})

hl.window_rule({
    match = {
        title = "^(Picture-in-Picture|Imagen en imagen)$",
    },
    float = true,
    pin = true,
})

