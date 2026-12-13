-- Each web formatter only runs where its project config exists; the first one available wins.
local web = { "oxfmt", "biome", "prettierd", "prettier", stop_after_first = true }

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        -- only format with biome where a biome.json exists; prettier handles the rest
        biome = {
          require_cwd = true,
        },
        -- prettier is gated by vim.g.lazyvim_prettier_needs_config; prettierd needs the same rule
        prettierd = {
          require_cwd = true,
        },
        -- vite.config.* is left out on purpose: almost every Vite project has one, not just Vite+ ones
        oxfmt = {
          cwd = require("conform.util").root_file(require("tool.oxfmt_diff").config_files),
          require_cwd = true,
        },
        djlint = {
          command = "djlint",
          args = { "--reformat", "-" },
        },
        stylelint = {
          command = "stylelint",
          args = { "--fix", "--stdin", "--stdin-filename", "$FILENAME" },
          stdin = true,
        },
      },
      formatters_by_ft = {
        lua = { "stylua" },
        fish = { "fish_indent" },
        python = { "isort", "black" },
        rust = { "rustfmt", lsp_format = "fallback" },
        javascript = web,
        javascriptreact = web,
        typescript = web,
        typescriptreact = web,
        json = web,
        jsonc = web,
        vue = web,
        svelte = web,
        astro = web,
        html = web,
        htmldjango = { "prettierd", "prettier", stop_after_first = true },
        kotlin = { "ktlint" },
        tera = { "djlint", "prettierd" },
        css = { "stylelint", "prettier" },
        scss = { "stylelint", "prettier" },
        less = { "stylelint", "prettier" },
        sass = { "stylelint", "prettier" },
      },
    },
  },
}
