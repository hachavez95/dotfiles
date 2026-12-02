-- Paleta de la barra de tabs, derivada del esquema integrado de WezTerm.
--
-- SCHEME es la unica fuente de verdad del tema: wezterm.lua lo lee de aqui
-- para config.color_scheme, y los colores de los tabs salen del mismo sitio.
-- Cambiar esta linea cambia las dos cosas a la vez, sin desincronizarse.
local wezterm = require("wezterm")

local SCHEME = "Tokyo Night Moon"

-- Si el nombre no existe, WezTerm descartaria la config entera sin avisar,
-- asi que se cae a un esquema conocido en vez de romper la barra.
local schemes = wezterm.color.get_builtin_schemes()
local scheme = schemes[SCHEME] or schemes["Tokyo Night"]

local function shade(hex, amount)
	local c = wezterm.color.parse(hex)
	if amount < 0 then
		return tostring(c:darken(-amount))
	end
	return tostring(c:lighten(amount))
end

-- Lo que el esquema expone tal cual: 16 ANSI + fondo y texto
local bg = scheme.background
local fg = scheme.foreground
local red = scheme.ansi[2]
local green = scheme.ansi[3]
local amber = scheme.ansi[4]
local blue = scheme.ansi[5]
local magenta = scheme.ansi[6]
local cyan = scheme.ansi[7]
local muted = scheme.ansi[8]
local surface = scheme.brights[1]

-- Lo que el esquema no trae. La rampa de grises que separa barra, tabs y
-- bordes no existe en un esquema de terminal, asi que se deriva aclarando u
-- oscureciendo el fondo y el gris base.
local bar_bg = shade(bg, -0.30)
local tab_bg = shade(bg, 0.10)
local divider = shade(surface, -0.15)
local dim = shade(surface, 0.08)

return {
	-- Nombre del esquema, consumido por wezterm.lua
	scheme = SCHEME,

	-- Tab activo
	tab_active_fg = bg,
	tab_active_bg = blue,

	-- Tab inactivo: fondo elevado sobre la barra para que el borde se note
	tab_inactive_fg = muted,
	tab_inactive_bg = tab_bg,

	-- Tab hover
	tab_hover_fg = bg,
	tab_hover_bg = cyan,

	-- Diagonal fina entre dos tabs inactivos
	tab_separator = divider,

	-- Boton de nuevo tab
	new_tab_fg = dim,
	new_tab_bg = bar_bg,
	new_tab_hover_fg = cyan,
	new_tab_hover_bg = tab_bg,

	-- Indicadores de estado
	ind_zoom = amber,
	ind_unseen = green,
	ind_running = magenta,
	-- Sobre el tab activo el fondo es claro, asi que los indicadores van oscuros
	ind_on_active = bg,

	-- Estilo "minimal": sin fondos, todo se juega con el color del texto
	tab_minimal_fg = dim,
	tab_minimal_active_fg = blue,
	tab_minimal_hover_fg = cyan,

	-- Estilo "blocks": franja de acento + fondo apenas elevado en el activo
	tab_accent_active = blue,
	tab_accent_inactive = divider,
	tab_block_active_bg = tab_bg,
	tab_block_active_fg = fg,

	-- Estilo "gradient": un color estable por posicion de tab, ciclico.
	-- Son los seis tonos que el esquema define; no hay mas sin inventarlos.
	tab_gradient = { blue, cyan, green, amber, red, magenta },
	tab_gradient_dim_fg = muted,
	tab_gradient_active_fg = bg,

	-- Estilo "unified": una sola capsula partida en segmentos
	tab_unified_divider = divider,

	-- Estilo "paper": el activo lleva el acento y los inactivos toman el fondo
	-- del terminal, fundiendose con el contenido hasta que los seleccionas.
	-- El azul es el acento de identidad del tema: a 9 grados de tono del fondo,
	-- y el color que el propio esquema usa para la seleccion. El verde de antes
	-- estaba a 145 grados, casi el complementario, y por eso desentonaba.
	paper_active_bg = blue,
	paper_active_fg = bg,
	-- Los inactivos deben retroceder: texto apagado, no el acento otra vez
	paper_inactive_bg = bg,
	paper_inactive_fg = muted,
	-- Costura entre dos tabs inactivos: comparten fondo, asi que sin ella el
	-- borde seria invisible y se fundirian en un solo bloque.
	paper_seam = shade(bg, 0.16),
	paper_hover_bg = cyan,
	paper_hover_fg = bg,

	-- Estilo "retro": monocromo, pero sobre la paleta del esquema. No inventa
	-- tonos propios: reutiliza el azul de acento, la barra y el gris apagado
	-- que ya usan los demas estilos.
	retro_phosphor = blue,
	retro_panel = bar_bg,
	retro_dim = muted,
	retro_divider = divider,

	-- Estilo "frame": la barra es el borde de una ventana TUI y los tabs van
	-- encastrados en el. Reutiliza la paleta, sin tonos propios.
	frame_rule = divider,
	frame_fg = muted,
	frame_active_bg = blue,
	frame_active_fg = bar_bg,
	frame_hover_fg = cyan,

	-- Leader key: el amarillo de Moon es ambar, hace de acento calido
	leader_fg = bg,
	leader_bg = amber,

	-- Tab bar background
	tab_bar_bg = bar_bg,
}
