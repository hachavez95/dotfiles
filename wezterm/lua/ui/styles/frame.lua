-- Estilo "frame": la barra se lee como el borde inferior de una ventana de
-- texto, y cada tab va encastrado en ese borde como una etiqueta. El activo
-- es una placa maciza incrustada en la linea; los demas, huecos en ella.
local colors = require("ui.colors")
local util = require("ui.tabutil")

-- Dibujo de caja de linea doble. Los remates llevan la linea hacia fuera,
-- asi el borde parece continuar por detras de cada etiqueta.
local RULE = utf8.char(0x2550)
local CAP_LEFT = utf8.char(0x2561)
local CAP_RIGHT = utf8.char(0x255e)

local M = {}

function M.setup(config)
	-- remates + linea a ambos lados + titulo + indicadores
	config.tab_max_width = 30
end

function M.render(tab, _, hover)
	local bar = colors.tab_bar_bg
	local rule = colors.frame_rule

	-- El remate toma el color de la placa cuando el tab esta activo, para que
	-- la etiqueta parezca una pieza sola y no un texto con adornos.
	local cap = rule
	if tab.is_active then
		cap = colors.frame_active_bg
	end

	local elements = {
		{ Background = { Color = bar } },
		{ Foreground = { Color = rule } },
		{ Text = RULE },
		{ Foreground = { Color = cap } },
		{ Text = CAP_LEFT },
	}

	if tab.is_active then
		table.insert(elements, { Background = { Color = colors.frame_active_bg } })
		table.insert(elements, { Foreground = { Color = colors.frame_active_fg } })
		table.insert(elements, { Attribute = { Intensity = "Bold" } })
	else
		table.insert(elements, { Foreground = { Color = hover and colors.frame_hover_fg or colors.frame_fg } })
	end

	table.insert(elements, { Text = " " .. util.title(tab) })

	util.push_indicators(elements, tab, true)

	table.insert(elements, { Text = " " })
	table.insert(elements, { Attribute = { Intensity = "Normal" } })

	table.insert(elements, { Background = { Color = bar } })
	table.insert(elements, { Foreground = { Color = cap } })
	table.insert(elements, { Text = CAP_RIGHT })
	table.insert(elements, { Foreground = { Color = rule } })
	table.insert(elements, { Text = RULE })

	return elements
end

return M
