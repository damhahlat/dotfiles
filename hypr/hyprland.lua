-- Resolve modules from this config's directory, independent of the launcher CWD.
local source = debug.getinfo(1, "S").source:sub(2)
local config_dir = source:match("(.*/)")
package.path = config_dir .. "?.lua;" .. config_dir .. "?/init.lua;" .. package.path

-- Keep this entrypoint intentionally small; each concern lives in modules/.
require("modules.monitors")
require("modules.environment")
require("modules.settings")
require("modules.appearance")
require("modules.animations")
require("modules.autostart")
require("modules.windowrules")
require("modules.keybinds")
