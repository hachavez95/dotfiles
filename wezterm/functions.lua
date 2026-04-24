local colors = require("colors")
local init = require("init")

local wezterm = init.wezterm
local functions = {}

local function truncate(str, max_len)
	if #str <= max_len then
		return str
	end

	return string.sub(str, 1, max_len - 3) .. "..."
end

-- Retorna el título del tab.
function functions.tab_title(tab_info)
	local title = tab_info.tab_title
	if title and #title > 0 then
		return truncate(title, 6)
	end
	return truncate(tab_info.active_pane.title, 6)
end

-- Estiliza los tabs.
function functions.format_tabs(tab, tabs, panes, hover, max_width)
	local title = functions.tab_title(tab)
	local left_edge_text_active = " {⯈ " .. tab.tab_index .. ": "
	local right_edge_text_active = "} "

	local left_edge_text_inactive = " [" .. tab.tab_index .. ": "
	local right_edge_text_inactive = "] "

	if tab.is_active then
		return {
			{ Background = { Color = colors.tab_active_bg } },
			{ Foreground = { Color = colors.tab_active_fg } },
			{ Text = left_edge_text_active },
			"ResetAttributes",
			{ Attribute = { Intensity = "Bold" } },
			{ Background = { Color = colors.tab_active_bg } },
			{ Foreground = { Color = colors.tab_active_fg } },
			{ Text = title },
			"ResetAttributes",
			{ Background = { Color = colors.tab_active_bg } },
			{ Foreground = { Color = colors.tab_active_fg } },
			{ Text = right_edge_text_active },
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
			{ Text = left_edge_text_inactive },
			"ResetAttributes",
			{ Background = { Color = bg_color } },
			{ Foreground = { Color = fg_color } },
			{ Text = title },
			"ResetAttributes",
			{ Background = { Color = bg_color } },
			{ Foreground = { Color = fg_color } },
			{ Text = right_edge_text_inactive },
		}
	end
end

-- Estiliza la tecla lider.
function functions.format_leader(window, _)
	-- leader inactive
	local prefix = ""

	-- leaader is active
	if window:leader_is_active() then
		prefix = "❮LEADER❯"
	end

	window:set_left_status(wezterm.format({
		{ Attribute = { Intensity = "Bold" } },
		{ Foreground = { Color = colors.leader_fg } },
		{ Background = { Color = colors.leader_bg } },
		{ Text = prefix },
	}))
end

function functions.format_tab_bar()
	return {
		tab_bar = {
			background = colors.tab_bar_bg,
		},
	}
end

return functions
