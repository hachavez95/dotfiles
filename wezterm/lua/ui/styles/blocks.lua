-- Estilo "blocks": franja de acento a la izquierda, al estilo de un editor
local colors = require("ui.colors")
local util = require("ui.tabutil")

local ACCENT = "▎"

local M = {}

function M.setup(config)
	-- Estilo denso: franja + titulo + indicadores
	config.tab_max_width = 27
end

function M.render(tab, _, hover)
	-- El activo se eleva con un fondo apenas mas claro; el resto va a ras de barra
	local accent, bg, fg = colors.tab_accent_inactive, colors.tab_bar_bg, colors.tab_inactive_fg
	if tab.is_active then
		accent, bg, fg = colors.tab_accent_active, colors.tab_block_active_bg, colors.tab_block_active_fg
	elseif hover then
		accent, fg = colors.tab_hover_bg, colors.tab_hover_bg
	end

	local elements = {
		{ Background = { Color = bg } },
		{ Foreground = { Color = accent } },
		{ Text = ACCENT },
		{ Foreground = { Color = fg } },
		{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
		{ Text = util.title(tab) },
		{ Attribute = { Intensity = "Normal" } },
	}

	util.push_indicators(elements, tab, false)

	table.insert(elements, { Text = " " })

	return elements
end

return M
