local init = require("init")
local keys = require("keys")
local functions = require("functions")

local wezterm = init.wezterm
local config = init.config

-- Atajos de teclado.
config.leader = keys.leader
config.keys = keys.keys

-- Usar x11 para mostrar el title bar y control buttons.
config.enable_wayland = false

-- Cursor.
config.default_cursor_style = "BlinkingBar"

-- Esquema de color para la terminal.
config.color_scheme = "Tokyo Night"

-- Opacidad de la terminal.
config.window_background_opacity = 0.9

-- Habilitar la barra de desplazamiento.
config.enable_scroll_bar = true

-- Configuración de la fuente.
config.font = wezterm.font("JetBrainsMono Nerd Font Mono", { weight = "Bold", italic = false })
config.font_size = 13

-- Configuración para los tabs.
config.hide_tab_bar_if_only_one_tab = false
config.tab_bar_at_bottom = true
config.use_fancy_tab_bar = false
config.tab_and_split_indices_are_zero_based = true

config.colors = functions.format_tab_bar()

-- Estiliza los tabs.
wezterm.on("format-tab-title", functions.format_tabs)

-- Estiliza la tecla lider.
wezterm.on("update-status", functions.format_leader)

return config
