return {
    "conform.nvim",
    opts = {
        format_on_save = {
            timeout_ms = 3000,
            lsp_format = "fallback",
        },
        formatters_by_ft = {
            lua = { "stylua" },
            javascript = { "prettier" },
            typescript = { "prettier" },
            html = { "prettier" },
            css = { "prettier" },
            json = { "prettier" },
            sh = { "shfmt" },
            c = { "clang-format" },
            cpp = { "clang-format" },
        },
    },
}
