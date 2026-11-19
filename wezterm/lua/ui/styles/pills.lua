-- Estilo "pills": cada tab es una capsula redondeada, separada por aire
local colors = require("ui.colors")
local util = require("ui.tabutil")

local M = {}

function M.setup(config)
	-- 2 medias lunas + titulo + indicadores + separacion
	config.tab_max_width = 30
end

function M.render(tab, _, hover)
	local bg, fg = util.palette(tab, hover)

	-- Las medias lunas se dibujan en el color de la capsula sobre el fondo de
	-- la barra: son el borde redondeado y a la vez el padding del tab.
	local elements = {
		{ Background = { Color = colors.tab_bar_bg } },
		{ Text = " " },
		{ Foreground = { Color = bg } },
		{ Text = util.HALF_LEFT },
		{ Background = { Color = bg } },
		{ Foreground = { Color = fg } },
		{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
		{ Text = util.title(tab) },
		{ Attribute = { Intensity = "Normal" } },
	}

	util.push_indicators(elements, tab, true)

	table.insert(elements, { Background = { Color = colors.tab_bar_bg } })
	table.insert(elements, { Foreground = { Color = bg } })
	table.insert(elements, { Text = util.HALF_RIGHT })

	return elements
end

return M
