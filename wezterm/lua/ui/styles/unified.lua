-- Estilo "unified": todos los tabs forman una sola capsula segmentada
local colors = require("ui.colors")
local util = require("ui.tabutil")

local DIVIDER = utf8.char(0x2502) -- barra vertical fina

local M = {}

function M.setup(config)
	config.tab_max_width = 28
end

function M.render(tab, tabs, hover)
	local bg, fg = util.palette(tab, hover)
	local is_first = tab.tab_index == 0
	local is_last = tab.tab_index == #tabs - 1

	local elements = {}

	-- Solo los extremos se redondean: el interior queda continuo
	if is_first then
		table.insert(elements, { Background = { Color = colors.tab_bar_bg } })
		table.insert(elements, { Foreground = { Color = bg } })
		table.insert(elements, { Text = util.HALF_LEFT })
	end

	table.insert(elements, { Background = { Color = bg } })
	table.insert(elements, { Foreground = { Color = fg } })
	table.insert(elements, { Text = " " })
	table.insert(elements, { Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } })
	table.insert(elements, { Text = util.title(tab) })
	table.insert(elements, { Attribute = { Intensity = "Normal" } })

	util.push_indicators(elements, tab, true)

	table.insert(elements, { Foreground = { Color = fg } })
	table.insert(elements, { Text = " " })

	if is_last then
		table.insert(elements, { Background = { Color = colors.tab_bar_bg } })
		table.insert(elements, { Foreground = { Color = bg } })
		table.insert(elements, { Text = util.HALF_RIGHT })
	else
		-- Divisor interno: va sobre el fondo del tab siguiente para que la
		-- capsula no se corte entre segmento y segmento.
		local next_bg = util.palette(tabs[tab.tab_index + 2], false)
		table.insert(elements, { Background = { Color = next_bg } })
		table.insert(elements, { Foreground = { Color = colors.tab_unified_divider } })
		table.insert(elements, { Text = DIVIDER })
	end

	return elements
end

return M
