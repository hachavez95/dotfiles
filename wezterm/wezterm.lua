local core = require("lua.core")
local config = core.config

-- Configurar opciones generales y apariencia/UI
require("lua.ui.status").setup()

-- Configurar atajos de teclado
require("lua.config.keys")

-- Opciones de ventana y sistema
config.enable_wayland = false
config.default_cursor_style = "BlinkingBar"

return config
