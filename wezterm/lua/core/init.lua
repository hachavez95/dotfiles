-- Inicializar la API de WezTerm y el constructor de configuración
local wezterm = require("wezterm")
local config = wezterm.config_builder()

return {
	wezterm = wezterm,
	config = config,
}
