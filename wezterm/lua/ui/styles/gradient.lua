-- Estilo "gradient": cada posicion de tab tiene su propio color fijo
local colors = require("ui.colors")
local util = require("ui.tabutil")

-- Marcadores por codepoint: escritos como literal se pierden al copiarlos
local MARK_ON = utf8.char(0x25cf)
local MARK_OFF = utf8.char(0x25cb)

local M = {}

function M.setup(config)
	config.tab_max_width = 28
end

-- El color depende del indice, no del estado: asi cada tab conserva su
-- identidad de color y se reconoce de un vistazo sin leer el titulo.
local function hue(tab)
	local palette = colors.tab_gradient
	return palette[(tab.tab_index % #palette) + 1]
end

function M.render(tab, _, hover)
	local color = hue(tab)

	-- Activo: color de relleno. Inactivo: el mismo color solo en el texto.
	local bg, fg = colors.tab_bar_bg, colors.tab_gradient_dim_fg
	if tab.is_active then
		bg, fg = color, colors.tab_gradient_active_fg
	elseif hover then
		fg = color
	end

	local elements = {
		{ Background = { Color = bg } },
		{ Foreground = { Color = tab.is_active and fg or color } },
		{ Text = " " },
		{ Attribute = { Intensity = "Bold" } },
		{ Text = tab.is_active and MARK_ON or MARK_OFF },
		{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
		{ Foreground = { Color = fg } },
		{ Text = " " .. util.title(tab) },
		{ Attribute = { Intensity = "Normal" } },
	}

	util.push_indicators(elements, tab, tab.is_active)

	table.insert(elements, { Text = " " })
	table.insert(elements, { Background = { Color = colors.tab_bar_bg } })
	table.insert(elements, { Text = " " })

	return elements
end

return M
