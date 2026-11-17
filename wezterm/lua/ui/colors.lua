-- Paleta de colores TokyoNight para WezTerm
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

local c = scheme_colors.tokyo_night

return {
	-- Tab activo
	tab_active_fg = c.bg,
	tab_active_bg = c.blue,

	-- Tab inactivo: un poco mas claro que la barra para que la diagonal se note
	tab_inactive_fg = c.dark5,
	tab_inactive_bg = c.bg_highlight,

	-- Tab hover
	tab_hover_fg = c.bg,
	tab_hover_bg = c.cyan,

	-- Diagonal fina entre dos tabs inactivos
	tab_separator = c.fg_gutter,

	-- Boton de nuevo tab
	new_tab_fg = c.dark3,
	new_tab_bg = c.bg_dark,
	new_tab_hover_fg = c.cyan,
	new_tab_hover_bg = c.bg_highlight,

	-- Indicadores de estado
	ind_zoom = c.orange,
	ind_unseen = c.green1,
	ind_running = c.magenta,
	-- Sobre el tab activo el fondo es claro, asi que los indicadores van oscuros
	ind_on_active = c.bg_dark,

	-- Estilo "minimal": sin fondos, todo se juega con el color del texto
	tab_minimal_fg = c.comment,
	tab_minimal_active_fg = c.blue,
	tab_minimal_hover_fg = c.cyan,

	-- Estilo "blocks": franja de acento + fondo apenas elevado en el activo
	tab_accent_active = c.blue,
	tab_accent_inactive = c.fg_gutter,
	tab_block_active_bg = c.bg_highlight,
	tab_block_active_fg = c.fg,

	-- Estilo "gradient": un color estable por posicion de tab, ciclico
	tab_gradient = { c.blue, c.cyan, c.green1, c.green, c.yellow, c.orange, c.red, c.magenta },
	tab_gradient_dim_fg = c.dark5,
	tab_gradient_active_fg = c.bg,

	-- Estilo "unified": una sola capsula partida en segmentos
	tab_unified_divider = c.fg_gutter,

	-- Leader key
	leader_fg = c.bg,
	leader_bg = c.orange,

	-- Tab bar background
	tab_bar_bg = c.bg_dark,
}
