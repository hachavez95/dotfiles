-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

-- Activar wordwrap
opt.textwidth = 80
opt.wrap = true
opt.linebreak = true

-- Configuración de identación.
opt.shiftwidth = 4
opt.tabstop = 4

-- Activar Telescope.
vim.g.lazyvim_picker = "telescope"

-- Desactivar el formateo luego de guardar.
vim.g.autoformat = false
