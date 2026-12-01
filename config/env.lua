-- Variables de entorno
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("QT_QPA_PLATFORM", "wayland")

-- Wayland para Firefox/Zen
hl.env("MOZ_ENABLE_WAYLAND", "1")

-- Chromium y derivados
hl.env("OZONE_PLATFORM", "wayland")

-- Cursor
hl.env("XCURSOR_SIZE", "24")
