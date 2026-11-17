-- Estilo "slant": tabs trapezoidales, con los bordes en diagonal inclinada
local colors = require("ui.colors")
local util = require("ui.tabutil")

-- Triangulos de Powerline Extra: el relleno queda del lado del cuerpo del tab
local EDGE_LEFT = utf8.char(0xe0ba)
local EDGE_RIGHT = utf8.char(0xe0b8)

local M = {}

function M.setup(config)
	-- 2 bordes + titulo + indicadores
	config.tab_max_width = 30
end

function M.render(tab, _, hover)
	local bg, fg = util.palette(tab, hover)

	-- Los bordes se pintan en el color del tab sobre el fondo de la barra:
	-- el triangulo hace de bisel, no hay que dibujar nada mas.
	local elements = {
		{ Background = { Color = colors.tab_bar_bg } },
		{ Foreground = { Color = bg } },
		{ Text = EDGE_LEFT },
		{ Background = { Color = bg } },
		{ Foreground = { Color = fg } },
		{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
		{ Text = util.title(tab) },
		{ Attribute = { Intensity = "Normal" } },
	}

	util.push_indicators(elements, tab, true)

	table.insert(elements, { Background = { Color = colors.tab_bar_bg } })
	table.insert(elements, { Foreground = { Color = bg } })
	table.insert(elements, { Text = EDGE_RIGHT })

	return elements
end

return M
