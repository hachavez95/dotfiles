-- incorporar la api de wezterm.
local wezterm = require("wezterm")

-- iniciamos la configuración.
local config = wezterm.config_builder()

return {
	wezterm = wezterm,
	config = config,
}
