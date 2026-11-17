local colors = require("ui.colors")

local SEP_HARD = utf8.char(0xe0b0)

local M = {}

function M.apply(wezterm, _)
	wezterm.on("update-status", function(window, _)
		if not window:leader_is_active() then
			window:set_left_status("")
			return
		end

		-- Mismo lenguaje visual que los tabs: bloque solido + diagonal
		window:set_left_status(wezterm.format({
			{ Background = { Color = colors.leader_bg } },
			{ Foreground = { Color = colors.leader_fg } },
			{ Attribute = { Intensity = "Bold" } },
			{ Text = " LEADER " },
			{ Attribute = { Intensity = "Normal" } },
			{ Background = { Color = colors.tab_bar_bg } },
			{ Foreground = { Color = colors.leader_bg } },
			{ Text = SEP_HARD },
		}))
	end)
end

return M
