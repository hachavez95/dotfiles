-- Estilo "retro": estetica de terminal antiguo hecha con la forma, no con el
-- color. Monocromo sobre la paleta del esquema, el tab activo en video
-- inverso y separadores de dibujo de caja.
local colors = require("ui.colors")
local util = require("ui.tabutil")

-- Medios bloques: puestos en este orden el relleno queda pegado al cuerpo,
-- asi el tab activo se lee como un bloque macizo de pixeles.
local EDGE_LEFT = utf8.char(0x2590)
local EDGE_RIGHT = utf8.char(0x258c)
local DIVIDER = utf8.char(0x2502)

local M = {}

function M.setup(config)
	-- El panel es la propia barra del tema: este estilo ya no la sobrescribe
	config.tab_max_width = 28
end

function M.render(tab, tabs, hover)
	local panel = colors.retro_panel
	local phosphor = colors.retro_phosphor
	local elements = {}

	if tab.is_active then
		-- Video inverso: el fosforo pasa a ser el fondo y el texto se apaga
		table.insert(elements, { Background = { Color = panel } })
		table.insert(elements, { Foreground = { Color = phosphor } })
		table.insert(elements, { Text = EDGE_LEFT })
		table.insert(elements, { Background = { Color = phosphor } })
		table.insert(elements, { Foreground = { Color = panel } })
		table.insert(elements, { Attribute = { Intensity = "Bold" } })
	else
		table.insert(elements, { Background = { Color = panel } })
		table.insert(elements, { Foreground = { Color = hover and phosphor or colors.retro_dim } })
		table.insert(elements, { Text = " " })
	end

	table.insert(elements, { Text = " " .. util.title(tab) })

	-- Monocromo tambien en los indicadores: un color aqui romperia el CRT.
	-- Sobre el bloque activo van apagados; sobre el panel, a brillo pleno.
	for _, ind in ipairs(util.indicators(tab)) do
		table.insert(elements, { Foreground = { Color = tab.is_active and panel or phosphor } })
		table.insert(elements, { Text = " " .. ind.glyph })
	end

	table.insert(elements, { Text = " " })

	if tab.is_active then
		table.insert(elements, { Attribute = { Intensity = "Normal" } })
		table.insert(elements, { Background = { Color = panel } })
		table.insert(elements, { Foreground = { Color = phosphor } })
		table.insert(elements, { Text = EDGE_RIGHT })
	else
		table.insert(elements, { Text = " " })
	end

	-- Separador vertical entre tabs, como las columnas de una TUI antigua
	if tab.tab_index < #tabs - 1 then
		table.insert(elements, { Background = { Color = panel } })
		table.insert(elements, { Foreground = { Color = colors.retro_divider } })
		table.insert(elements, { Text = DIVIDER })
	end

	return elements
end

return M
