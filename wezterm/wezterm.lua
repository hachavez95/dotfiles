local wezterm = require("wezterm")

-- Asegurar que Lua encuentre los módulos dentro de la carpeta de configuración (soporta Windows y Linux)
local config_dir = wezterm.config_dir
package.path = package.path .. ";" .. config_dir .. "/lua/?.lua;" .. config_dir .. "/lua/?/init.lua"

local core = require("core")
local platform = require("core.platform")
local config = core.config

-- Configurar opciones generales y apariencia visual
-- El nombre del esquema vive en ui/colors.lua, que ademas deriva de el los
-- colores de la barra de tabs: cambiarlo ahi mueve tema y tabs a la vez.
config.color_scheme = require("ui.colors").scheme
config.window_background_opacity = 1
config.enable_scroll_bar = true
-- Lista de respaldo: en un equipo sin la Nerd Font instalada, WezTerm caeria
-- a una fuente interna distinta sin avisar. Asi degrada a algo previsible.
config.font = wezterm.font_with_fallback({
  { family = "JetBrainsMono Nerd Font Mono", weight = "Bold" },
  { family = "JetBrains Mono", weight = "Bold" },
  "Consolas",
})

-- Con la base ya en Bold no queda peso al que subir, asi que la negrita
-- abandonaba la familia y saltaba a la fuente interna de WezTerm: el texto en
-- negrita cambiaba de tipografia. Esta regla la manda a ExtraBold, que si
-- existe en la familia; si en otro equipo no estuviera, se queda en Bold.
config.font_rules = {
  {
    intensity = "Bold",
    italic = false,
    font = wezterm.font_with_fallback({
      { family = "JetBrainsMono Nerd Font Mono", weight = "ExtraBold" },
      { family = "JetBrainsMono Nerd Font Mono", weight = "Bold" },
      { family = "JetBrains Mono", weight = "Bold" },
    }),
  },
  {
    intensity = "Bold",
    italic = true,
    font = wezterm.font_with_fallback({
      { family = "JetBrainsMono Nerd Font Mono", weight = "ExtraBold", style = "Italic" },
      { family = "JetBrainsMono Nerd Font Mono", weight = "Bold", style = "Italic" },
    }),
  },
}
config.font_size = 13

-- Cargar submódulos de UI
require("ui.tabs").apply(wezterm, config)
require("ui.status").apply(wezterm, config)

-- Cargar atajos de teclado
require("config.keys")

-- Opciones de ventana y sistema
-- Solo se toca en Linux, y siguiendo lo que anuncie la sesion.
-- En Windows y macOS la opcion se ignora, asi que ni la fijamos.
if platform.is_linux then
  config.enable_wayland = platform.use_wayland()
end
config.default_cursor_style = "BlinkingBar"

config.ssh_domains = {
  {
    name = "homeserver",
    remote_address = "192.168.1.77",
    username = "gavinmitchell",
    multiplexing = "None",
  },
}

-- La shell se decide por plataforma: PowerShell 7 si esta instalado, el
-- powershell del sistema si no, y en Linux ninguna (gana el shell de login).
local prog = platform.default_prog()
if prog then
  config.default_prog = prog
end

return config
