-- Estilo "minimal": sin fondos. El tab activo se marca con color + subrayado.
local colors = require("ui.colors")
local util = require("ui.tabutil")

local M = {}

function M.setup(config)
	-- No hay separadores ni bordes, solo aire a los lados
	config.tab_max_width = 26
end

function M.render(tab, _, hover)
	local fg = colors.tab_minimal_fg
	if tab.is_active then
		fg = colors.tab_minimal_active_fg
	elseif hover then
		fg = colors.tab_minimal_hover_fg
	end

	-- El subrayado abarca titulo e indicadores para que marque el tab entero
	local elements = {
		{ Background = { Color = colors.tab_bar_bg } },
		{ Foreground = { Color = fg } },
		{ Text = "  " },
		{ Attribute = { Underline = tab.is_active and "Single" or "None" } },
		{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
		{ Text = util.title(tab) },
	}

	-- Sin fondo claro detras: los indicadores conservan su color propio
	util.push_indicators(elements, tab, false)

	table.insert(elements, { Foreground = { Color = fg } })
	table.insert(elements, { Text = "  " })
	table.insert(elements, { Attribute = { Underline = "None" } })
	table.insert(elements, { Attribute = { Intensity = "Normal" } })

	return elements
end

return M
