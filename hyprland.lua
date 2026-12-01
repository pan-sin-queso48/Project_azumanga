-- Asegura que ~/.config/hypr sea buscado por require()
local config_dir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr"
package.path = config_dir .. "/?.lua;" .. config_dir .. "/?/init.lua;" .. package.path

local vars = require("config.vars")

require("config.env")
require("config.input")
require("config.appearance")
require("config.binds")(vars)
require("config.autostart")(vars)
require("config.rules")
