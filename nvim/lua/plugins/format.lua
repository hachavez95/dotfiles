return {
    "conform.nvim",
    opts = {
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
