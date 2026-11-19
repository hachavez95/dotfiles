-- Estilo "paper": los tabs inactivos toman el color del fondo del terminal y
-- se funden con el contenido, mientras el activo destaca con el acento. Los
-- bordes inclinados y la costura imitan el solape de unas pestanas fisicas.
local colors = require("ui.colors")
local util = require("ui.tabutil")

-- Triangulo superior-izquierdo: deja el tab mas ancho arriba, que es como
-- debe inclinarse con la barra abajo. Con la barra arriba se usaria 0xe0b8.
local EDGE = utf8.char(0xe0bc)

local M = {}

function M.setup(config)
	config.tab_max_width = 30
end

local function palette(tab, hover)
	if tab.is_active then
		return colors.paper_active_bg, colors.paper_active_fg
	elseif hover then
		return colors.paper_hover_bg, colors.paper_hover_fg
	end
	return colors.paper_inactive_bg, colors.paper_inactive_fg
end

function M.render(tab, tabs, hover)
	local bg, fg = palette(tab, hover)

	local elements = {
		{ Background = { Color = bg } },
		{ Foreground = { Color = fg } },
		{ Text = "  " },
		{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
		{ Text = util.title(tab) },
		{ Attribute = { Intensity = "Normal" } },
	}

	-- El activo tiene fondo claro, como en el resto de estilos
	util.push_indicators(elements, tab, true)

	table.insert(elements, { Foreground = { Color = fg } })
	table.insert(elements, { Text = "  " })

	-- El borde se pinta mitad con el color de este tab y mitad con el del
	-- siguiente: es lo que da la sensacion de que uno monta sobre otro.
	local next_tab = tabs[tab.tab_index + 2]
	local next_bg = colors.tab_bar_bg
	if next_tab then
		next_bg = palette(next_tab, false)
	end

	-- Si el vecino comparte color, el triangulo seria invisible: se pinta
	-- entonces con la costura, que hace de sombra del solape.
	local edge_fg = bg
	if next_bg == bg then
		edge_fg = colors.paper_seam
	end

	table.insert(elements, { Background = { Color = next_bg } })
	table.insert(elements, { Foreground = { Color = edge_fg } })
	table.insert(elements, { Text = EDGE })

	return elements
end

return M
