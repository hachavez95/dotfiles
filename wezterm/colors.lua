-------------
-- COLORES --
-------------

-- El esquema de colores sera de TokyoNight.
local scheme_colors = {
	tokyo_night = {
		-- Colores base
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

		-- Colores primarios
		blue0 = "#3d59a1",
		blue = "#7aa2f7",
		cyan = "#7dcfff",
		blue1 = "#2ac3de",
		blue2 = "#0db9d7",
		blue5 = "#89ddff",
		blue6 = "#b4f9f8",
		blue7 = "#394b70",

		-- Colores de énfasis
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

-- Colores para los tabs activos, inactivos, etc.
local colors = {
	-- Tab activo
	tab_active_fg = scheme_colors.tokyo_night.bg,
	tab_active_bg = scheme_colors.tokyo_night.blue,

	-- Tab inactivo
	tab_inactive_fg = scheme_colors.tokyo_night.fg_dark,
	tab_inactive_bg = scheme_colors.tokyo_night.bg_dark,

	-- Tab hover
	tab_hover_fg = scheme_colors.tokyo_night.bg,
	tab_hover_bg = scheme_colors.tokyo_night.cyan,

	-- Leader key
	leader_fg = scheme_colors.tokyo_night.bg,
	leader_bg = scheme_colors.tokyo_night.orange,

	-- Tab bar background
	tab_bar_bg = scheme_colors.tokyo_night.bg_dark,
}

return colors
