-- Estilo "powerline": tabs encadenados por diagonales
local colors = require("ui.colors")
local util = require("ui.tabutil")

local M = {}

function M.setup(config)
	-- titulo + indicadores + diagonal
	config.tab_max_width = 28
end

function M.render(tab, tabs, hover)
	local bg, fg = util.palette(tab, hover)

	local elements = {
		{ Background = { Color = bg } },
		{ Foreground = { Color = fg } },
		{ Text = " " },
		{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
		{ Text = util.title(tab) },
		{ Attribute = { Intensity = "Normal" } },
	}

	util.push_indicators(elements, tab, true)

	table.insert(elements, { Foreground = { Color = fg } })
	table.insert(elements, { Text = " " })

	-- La diagonal se pinta con el fondo del tab siguiente detras, para que los
	-- tabs queden encadenados sin cortes de color.
	local next_tab = tabs[tab.tab_index + 2]
	local next_bg = colors.tab_bar_bg
	if next_tab then
		next_bg = util.palette(next_tab, false)
	end

	local between_inactive = not tab.is_active and not hover and next_tab and not next_tab.is_active
	if between_inactive then
		-- Entre dos tabs inactivos basta la diagonal fina
		table.insert(elements, { Background = { Color = bg } })
		table.insert(elements, { Foreground = { Color = colors.tab_separator } })
		table.insert(elements, { Text = util.SEP_SOFT })
	else
		table.insert(elements, { Background = { Color = next_bg } })
		table.insert(elements, { Foreground = { Color = bg } })
		table.insert(elements, { Text = util.SEP_HARD })
	end

	return elements
end

return M
