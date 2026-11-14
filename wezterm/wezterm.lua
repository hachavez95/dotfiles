local core = require("lua.core")
local wezterm = core.wezterm
local config = core.config

-- Configurar opciones generales y apariencia visual
config.color_scheme = "Tokyo Night"
config.window_background_opacity = 0.9
config.enable_scroll_bar = true
config.font = wezterm.font("JetBrainsMono Nerd Font Mono", { weight = "Bold", italic = false })
config.font_size = 13

-- Cargar submódulos de UI
require("lua.ui.tabs").apply(wezterm, config)
require("lua.ui.status").apply(wezterm, config)

-- Cargar atajos de teclado
require("lua.config.keys")

-- Opciones de ventana y sistema
config.enable_wayland = false
config.default_cursor_style = "BlinkingBar"

return config
