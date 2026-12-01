return function(vars)
local mainMod = vars.mainMod
local terminal = vars.terminal
local fileManager = vars.fileManager
local browser = vars.browser
local home = vars.home
local menu = vars.menu

-- Aplicaciones y menús
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("steam"))
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd("kate"))

-- Ventanas y layout
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("dolphin ~"))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- Sistema, capturas, utilidades y notificaciones
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/p.sh"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/m.sh"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind("Print", hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/para_tomar_capturas_con_grim.sh"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t"))
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("hyprpicker -n -a"))

-- Multimedia y scripts personales
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("playlist.sh"))
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd("strawberry"))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("azu.sh"))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("playerctl --player=mpv next"))
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("playerctl --player=mpv previous"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("playerctl --player=mpv play-pause"))
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("pkill mpv"))

-- Escritorios (1 al 10 -> 1..9 y 0)
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    end

    -- Mover ventanas a escritorios
    for i = 1, 10 do
        local key = tostring(i % 10)
        hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
        end

        -- Foco entre ventanas
        hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
        hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
        hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
        hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

        -- Ratón
        hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
        hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
        end
