local colors = require("lua.ui.colors")

local function truncate(str, max_len)
	if #str <= max_len then
		return str
	end
	return string.sub(str, 1, max_len - 3) .. "..."
end

local function tab_title(tab_info)
	local title = tab_info.tab_title
	if title and #title > 0 then
		return truncate(title, 6)
	end
	return truncate(tab_info.active_pane.title, 6)
end

local M = {}

function M.apply(wezterm, config)
	config.hide_tab_bar_if_only_one_tab = false
	config.tab_bar_at_bottom = true
	config.use_fancy_tab_bar = false
	config.tab_and_split_indices_are_zero_based = true

	config.colors = {
		tab_bar = {
			background = colors.tab_bar_bg,
		},
	}

	wezterm.on("format-tab-title", function(tab, tabs, panes, hover, max_width)
		local title = tab_title(tab)
		local left_edge_active = " {⯈ " .. tab.tab_index .. ": "
		local right_edge_active = "} "
		local left_edge_inactive = " [" .. tab.tab_index .. ": "
		local right_edge_inactive = "] "

		if tab.is_active then
			return {
				{ Background = { Color = colors.tab_active_bg } },
				{ Foreground = { Color = colors.tab_active_fg } },
				{ Text = left_edge_active },
				"ResetAttributes",
				{ Attribute = { Intensity = "Bold" } },
				{ Background = { Color = colors.tab_active_bg } },
				{ Foreground = { Color = colors.tab_active_fg } },
				{ Text = title },
				"ResetAttributes",
				{ Background = { Color = colors.tab_active_bg } },
				{ Foreground = { Color = colors.tab_active_fg } },
				{ Text = right_edge_active },
			}
		else
			local bg_color = colors.tab_inactive_bg
			local fg_color = colors.tab_inactive_fg

			if hover then
				bg_color = colors.tab_hover_bg
				fg_color = colors.tab_hover_fg
			end

			return {
				{ Background = { Color = bg_color } },
				{ Foreground = { Color = fg_color } },
				{ Text = left_edge_inactive },
				"ResetAttributes",
				{ Background = { Color = bg_color } },
				{ Foreground = { Color = fg_color } },
				{ Text = title },
				"ResetAttributes",
				{ Background = { Color = bg_color } },
				{ Foreground = { Color = fg_color } },
				{ Text = right_edge_inactive },
			}
		end
	end)
end

return M
