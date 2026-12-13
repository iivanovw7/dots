-- Warn about code oxfmt would reformat, in projects that have an oxfmt config.
local oxfmt_diff = require("tool.oxfmt_diff")

local filetypes = {
  "javascript",
  "javascriptreact",
  "typescript",
  "typescriptreact",
  "json",
  "jsonc",
  "vue",
  "svelte",
  "astro",
}

local function current_file()
  return vim.api.nvim_buf_get_name(0)
end

return {
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters = opts.linters or {}
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.scss = opts.linters_by_ft.scss or { "stylelint" }

      opts.linters.oxfmt_diff = {
        cmd = function()
          return oxfmt_diff.find_cmd(current_file())
        end,
        args = {
          "--config",
          function()
            return oxfmt_diff.find_config(current_file())
          end,
          "--stdin-filepath",
          current_file,
        },
        stdin = true,
        append_fname = false,
        stream = "stdout",
        -- a syntax error makes oxfmt exit non-zero with no output; that means "nothing to report"
        ignore_exitcode = true,
        parser = function(output, bufnr)
          return oxfmt_diff.diagnostics(vim.api.nvim_buf_get_lines(bufnr, 0, -1, false), output)
        end,
        condition = function(ctx)
          return oxfmt_diff.find_config(ctx.filename) ~= nil
        end,
      }

      for _, ft in ipairs(filetypes) do
        opts.linters_by_ft[ft] = opts.linters_by_ft[ft] or {}
        table.insert(opts.linters_by_ft[ft], "oxfmt_diff")
      end
    end,
  },
}
