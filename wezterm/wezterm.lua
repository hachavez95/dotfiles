local wezterm = require("wezterm")

-- Asegurar que Lua encuentre los módulos dentro de la carpeta de configuración (soporta Windows y Linux)
local config_dir = wezterm.config_dir
package.path = package.path .. ";" .. config_dir .. "/lua/?.lua;" .. config_dir .. "/lua/?/init.lua"

local core = require("core")
local config = core.config

-- Configurar opciones generales y apariencia visual
-- El nombre del esquema vive en ui/colors.lua, que ademas deriva de el los
-- colores de la barra de tabs: cambiarlo ahi mueve tema y tabs a la vez.
config.color_scheme = require("ui.colors").scheme
config.window_background_opacity = 0.9
config.enable_scroll_bar = true
config.font = wezterm.font("JetBrainsMono Nerd Font Mono", { weight = "Bold", italic = false })
config.font_size = 13

-- Cargar submódulos de UI
require("ui.tabs").apply(wezterm, config)
require("ui.status").apply(wezterm, config)

-- Cargar atajos de teclado
require("config.keys")

-- Opciones de ventana y sistema
config.enable_wayland = false
config.default_cursor_style = "BlinkingBar"

config.ssh_domains = {
  {
    name = "homeserver",
    remote_address = "192.168.1.77",
    username = "gavinmitchell",
    multiplexing = "None",
  },
}

if wezterm.target_triple:find("windows") then
  config.default_prog = { "pwsh.exe", "-NoLogo" }
end

return config
