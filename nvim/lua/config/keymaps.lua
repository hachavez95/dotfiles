-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<leader>a", "ggVG", { desc = "Seleccionar todo" })

-- Guardado de archivo luego de aplicar formateo.
vim.keymap.set({ "n", "v" }, "<leader>cf", function()
    LazyVim.format({ force = true })
    if vim.bo.modified and vim.bo.buftype == "" then
        vim.cmd.write()
    end
end, { desc = "Format" })
