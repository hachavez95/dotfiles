-- Esquema de colores TokyoNight personalizado para WezTerm
local scheme_colors = {
	tokyo_night = {
		bg = "#1a1b26",
		bg_dark = "#16161e",
		bg_highlight = "#292e42",
		terminal_black = "#414868",
		fg = "#c0caf5",
		fg_dark = "#a9b1d6",
		fg_gutter = "#3b4261",
		dark3 = "#545c7e",
		comment = "#565f89",
		dark5 = "#737aa2",

		blue0 = "#3d59a1",
		blue = "#7aa2f7",
		cyan = "#7dcfff",
		blue1 = "#2ac3de",
		blue2 = "#0db9d7",
		blue5 = "#89ddff",
		blue6 = "#b4f9f8",
		blue7 = "#394b70",

		magenta = "#bb9af7",
		magenta2 = "#ff007c",
		purple = "#9d7cd8",
		orange = "#ff9e64",
		yellow = "#e0af68",
		green = "#9ece6a",
		green1 = "#73daca",
		green2 = "#41a6b5",
		teal = "#1abc9c",
		red = "#f7768e",
		red1 = "#db4b4b",
	},
}

local colors = {
	tab_active_fg = scheme_colors.tokyo_night.bg,
	tab_active_bg = scheme_colors.tokyo_night.blue,
	tab_inactive_fg = scheme_colors.tokyo_night.fg_dark,
	tab_inactive_bg = scheme_colors.tokyo_night.bg_dark,
	tab_hover_fg = scheme_colors.tokyo_night.bg,
	tab_hover_bg = scheme_colors.tokyo_night.cyan,
	leader_fg = scheme_colors.tokyo_night.bg,
	leader_bg = scheme_colors.tokyo_night.orange,
	tab_bar_bg = scheme_colors.tokyo_night.bg_dark,
}

local core = require("lua.core")
local wezterm = core.wezterm
local config = core.config

local function truncate(str, max_len)
	if #str <= max_len then
		return str
	end
	return string.sub(str, 1, max_len - 3) .. "..."
end

local M = {}

local function tab_title(tab_info)
	local title = tab_info.tab_title
	if title and #title > 0 then
		return truncate(title, 6)
	end
	return truncate(tab_info.active_pane.title, 6)
end

function M.setup()
	config.color_scheme = "Tokyo Night"
	config.window_background_opacity = 0.9
	config.enable_scroll_bar = true
	config.font = wezterm.font("JetBrainsMono Nerd Font Mono", { weight = "Bold", italic = false })
	config.font_size = 13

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
