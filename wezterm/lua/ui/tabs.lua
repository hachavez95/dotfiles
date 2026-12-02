local colors = require("ui.colors")

-- Estilo activo de la barra de tabs. Ver lua/ui/styles/ para las variantes
-- disponibles: "powerline" | "pills" | "minimal" | "blocks" | "slant"
-- | "gradient" | "unified" | "paper" | "retro" | "frame"
local STYLE = "frame"

local M = {}

function M.apply(wezterm, config)
	config.hide_tab_bar_if_only_one_tab = false
	config.tab_bar_at_bottom = true
	config.use_fancy_tab_bar = false
	config.tab_and_split_indices_are_zero_based = true

	config.colors = {
		tab_bar = {
			background = colors.tab_bar_bg,
			new_tab = {
				bg_color = colors.new_tab_bg,
				fg_color = colors.new_tab_fg,
			},
			new_tab_hover = {
				bg_color = colors.new_tab_hover_bg,
				fg_color = colors.new_tab_hover_fg,
				italic = false,
			},
		},
	}

	local style = require("ui.styles." .. STYLE)
	style.setup(config)

	wezterm.on("format-tab-title", function(tab, tabs, _, _, hover, _)
		return style.render(tab, tabs, hover)
	end)
end

return M
