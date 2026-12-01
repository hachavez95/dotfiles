-- Utilidades compartidas por los estilos de tab (lua/ui/styles/*.lua)
local wezterm = require("wezterm")
local colors = require("ui.colors")

local M = {}

-- Separadores powerline. Codepoints fijos: los nombres de wezterm.nerdfonts
-- cambian entre versiones, los codepoints no.
M.SEP_HARD = utf8.char(0xe0b0)
M.SEP_SOFT = utf8.char(0xe0b1)
M.HALF_LEFT = utf8.char(0xe0b6)
M.HALF_RIGHT = utf8.char(0xe0b4)

M.MAX_TITLE = 18

-- Si el proceso en primer plano no es una shell, el tab marca "algo corriendo"
local SHELLS = {
	["pwsh.exe"] = true,
	["powershell.exe"] = true,
	["cmd.exe"] = true,
	-- WSL se expone como wslhost.exe: es la shell, no un proceso en ejecucion
	["wslhost.exe"] = true,
	["wsl.exe"] = true,
	["bash.exe"] = true,
	["bash"] = true,
	["zsh"] = true,
	["fish"] = true,
	["sh"] = true,
	["nu"] = true,
}

local function glyph(name, fallback)
	local g = wezterm.nerdfonts[name]
	if g and #g > 0 then
		return g
	end
	return fallback
end

local ICON_ZOOM = glyph("md_arrow_expand_all", "⤢")
local ICON_UNSEEN = glyph("md_circle_medium", "●")
local ICON_RUNNING = glyph("md_cog", "✶")

-- Los campos de TabInformation/PaneInformation cambian entre versiones de
-- WezTerm, y leer uno inexistente aborta el render: la barra entera cae al
-- formato por defecto sin avisar. Por eso se consultan de forma defensiva.
local function field(obj, name)
	local ok, value = pcall(function()
		return obj[name]
	end)
	if ok then
		return value
	end
	return nil
end

local function basename(path)
	if not path or #path == 0 then
		return nil
	end
	return (path:gsub("\\", "/")):match("([^/]+)$")
end

-- Colores de un tab segun su estado. Recibe hover como parametro para poder
-- consultar tambien el estado del tab vecino.
function M.palette(tab, hover)
	if tab.is_active then
		return colors.tab_active_bg, colors.tab_active_fg
	elseif hover then
		return colors.tab_hover_bg, colors.tab_hover_fg
	end
	return colors.tab_inactive_bg, colors.tab_inactive_fg
end

-- Ancho en columnas, no en bytes, para no partir caracteres Unicode
function M.title(tab, max_len)
	max_len = max_len or M.MAX_TITLE
	-- Nombre por defecto "Tab N". tab_index siempre es 0-based en la API, igual
	-- que ActivateTab, asi que el numero coincide con el atajo LEADER+N.
	-- Un titulo puesto a mano con LEADER+r tiene prioridad sobre esto.
	local title = field(tab, "tab_title")
	if not title or #title == 0 then
		title = "Tab " .. tostring(field(tab, "tab_index") or 0)
	end
	if wezterm.column_width(title) <= max_len then
		return title
	end
	return wezterm.truncate_right(title, max_len - 1) .. "…"
end

-- Indicadores de estado del tab, en orden de prioridad visual
function M.indicators(tab)
	local out = {}
	local pane = tab.active_pane

	if field(pane, "is_zoomed") then
		table.insert(out, { glyph = ICON_ZOOM, color = colors.ind_zoom })
	end

	-- En WezTerm >= 2024-06 el campo vive en el tab; antes solo en el pane
	local unseen = field(tab, "has_unseen_output")
	if unseen == nil then
		unseen = field(pane, "has_unseen_output")
	end
	if unseen and not tab.is_active then
		table.insert(out, { glyph = ICON_UNSEEN, color = colors.ind_unseen })
	end

	local proc = basename(field(pane, "foreground_process_name"))
	if proc and not SHELLS[proc:lower()] then
		table.insert(out, { glyph = ICON_RUNNING, color = colors.ind_running })
	end

	return out
end

-- Pinta los indicadores dentro de elements.
-- light_bg: true si el tab activo tiene fondo claro, para oscurecer el glifo.
-- Los estilos sin fondo (minimal) pasan false y conservan el color propio.
function M.push_indicators(elements, tab, light_bg)
	for _, ind in ipairs(M.indicators(tab)) do
		local color = ind.color
		if light_bg and tab.is_active then
			color = colors.ind_on_active
		end
		table.insert(elements, { Foreground = { Color = color } })
		table.insert(elements, { Text = " " .. ind.glyph })
	end
end

return M
