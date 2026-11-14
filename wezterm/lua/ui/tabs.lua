local colors = require("ui.colors")

local MAX_TITLE = 15

-- Usa el ancho en columnas (no bytes) para no romper caracteres Unicode
local function truncate(wezterm, str, max_len)
	if wezterm.column_width(str) <= max_len then
		return str
	end
	return wezterm.truncate_right(str, max_len) .. "..."
end

local function tab_title(wezterm, tab_info)
	local title = tab_info.tab_title
	if not title or #title == 0 then
		title = tab_info.active_pane.title
	end
	return truncate(wezterm, title, MAX_TITLE)
end

local M = {}

function M.apply(wezterm, config)
	config.hide_tab_bar_if_only_one_tab = false
	config.tab_bar_at_bottom = true
	config.use_fancy_tab_bar = false
	config.tab_and_split_indices_are_zero_based = true

	-- "[<glyph> " + 15 + "..." + "]" + separador = ancho estimado; damos margen
	config.tab_max_width = 26

	config.colors = {
		tab_bar = {
			background = colors.tab_bar_bg,
		},
	}

	wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
		local title = tab_title(wezterm, tab)
		local nf = wezterm.nerdfonts

		local bg, fg, left
		if tab.is_active then
			bg, fg = colors.tab_active_bg, colors.tab_active_fg
			left = "[" .. nf.cod_circle_filled .. " "
		else
			bg, fg = colors.tab_inactive_bg, colors.tab_inactive_fg
			left = "[" .. nf.cod_circle_large .. " "
			if hover then
				bg, fg = colors.tab_hover_bg, colors.tab_hover_fg
			end
		end

		return {
			-- Separador entre pestañas, con el color de fondo de la barra
			{ Background = { Color = colors.tab_bar_bg } },
			{ Text = " " },
			{ Background = { Color = bg } },
			{ Foreground = { Color = fg } },
			{ Text = left },
			{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
			{ Text = title },
			{ Attribute = { Intensity = "Normal" } },
			{ Text = "]" },
		}
	end)
end

return M
