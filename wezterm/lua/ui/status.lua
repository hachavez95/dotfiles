local colors = require("lua.ui.colors")

local M = {}

function M.apply(wezterm, _)
	wezterm.on("update-status", function(window, _)
		local prefix = ""
		if window:leader_is_active() then
			prefix = "❮LEADER❯"
		end

		window:set_left_status(wezterm.format({
			{ Attribute = { Intensity = "Bold" } },
			{ Foreground = { Color = colors.leader_fg } },
			{ Background = { Color = colors.leader_bg } },
			{ Text = prefix },
		}))
	end)
end

return M
