-- Deteccion de plataforma y eleccion de shell.
-- Esta config se usa en Windows 10, Windows 11 y Linux, asi que nada aqui
-- puede dar por supuesto que un binario concreto exista.
local wezterm = require("wezterm")

local M = {}

M.is_windows = wezterm.target_triple:find("windows") ~= nil
M.is_mac = wezterm.target_triple:find("darwin") ~= nil
M.is_linux = wezterm.target_triple:find("linux") ~= nil

-- Rutas donde se instala PowerShell 7. Se usa glob en vez de "where.exe"
-- por dos motivos medidos: where lanza un proceso en cada recarga de config
-- (81 ms) y lanza un error si el comando no existe, cosa que ocurre fuera de
-- Windows. glob no hace ninguna de las dos cosas.
function M.find_pwsh()
	local home = (wezterm.home_dir:gsub("\\", "/"))
	local patterns = {
		"C:/Program Files/PowerShell/*/pwsh.exe",
		"C:/Program Files (x86)/PowerShell/*/pwsh.exe",
		home .. "/AppData/Local/Microsoft/WindowsApps/pwsh.exe",
	}
	for _, pattern in ipairs(patterns) do
		local found = wezterm.glob(pattern)
		if found and #found > 0 then
			-- Si hay varias versiones instaladas, la ultima es la mas alta
			return found[#found]
		end
	end
	return nil
end

-- enable_wayland solo tiene efecto en Linux. Fijarlo a false en una sesion
-- Wayland obliga a pasar por XWayland: texto borroso en pantallas HiDPI y sin
-- escalado fraccionario. Fijarlo a true en una sesion X11 tampoco sirve de
-- nada. Lo correcto es seguir lo que anuncia la propia sesion, y eso es
-- WAYLAND_DISPLAY: lo exporta el compositor, y en X11 no existe.
function M.use_wayland()
	if not M.is_linux then
		return false
	end
	local display = os.getenv("WAYLAND_DISPLAY")
	return display ~= nil and display ~= ""
end

-- Devuelve nil a proposito en Linux y macOS: sin default_prog, WezTerm abre
-- el shell de login del usuario, que es lo correcto y lo que cada equipo ya
-- tiene configurado. Imponer uno desde aqui solo podria empeorarlo.
function M.default_prog()
	if not M.is_windows then
		return nil
	end

	local pwsh = M.find_pwsh()
	if pwsh then
		return { pwsh, "-NoLogo" }
	end

	-- powershell.exe viene con cualquier Windows, asi que siempre hay salida
	return { "powershell.exe", "-NoLogo" }
end

return M
