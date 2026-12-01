return function(vars)
local home = vars.home

hl.on("hyprland.start", function()
hl.exec_cmd("/usr/libexec/xdg-desktop-portal-hyprland")
hl.exec_cmd("hyprpaper")
hl.exec_cmd("bash " .. home .. "/.config/hypr/cambiar_fondo.sh")
hl.exec_cmd("waybar")
hl.exec_cmd("swaync")
end)
end
