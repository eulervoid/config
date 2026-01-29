return { -- Autoformat
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = false, lsp_fallback = true })
      end,
      mode = "n",
      desc = "Format buffer",
    },
  },
  opts = {
    notify_on_error = false,
    default_format_opts = {
      timeout_ms = 1000,
      async = false,
      quiet = false,
      lsp_format = "fallback",
    },
    format_on_save = function(bufnr)
      -- Disable "format_on_save lsp_fallback" for languages that don"t
      -- have a well standardized coding style. You can add additional
      -- languages here or re-enable it for the disabled ones.
      local disable_filetypes = {
        c = true,
        cpp = true,
        typescript = true,
        javascript = true,
        typescriptreact = true,
        javascriptreact = true,
      }
      return {
        timeout_ms = 500,
        lsp_fallback = not disable_filetypes[vim.bo[bufnr].filetype],
      }
    end,
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff_format", "ruff_organize_imports" },
      javascript = { "oxfmt", "prettierd", "biome", stop_after_first = true },
      javascriptreact = { "oxfmt", "prettierd", "biome", stop_after_first = true },
      typescript = { "oxfmt", "prettierd", "biome", stop_after_first = true },
      typescriptreact = { "oxfmt", "prettierd", "biome", stop_after_first = true },
      json = { "oxfmt", "prettierd", "biome", stop_after_first = true },
    },
    formatters = {
      prettierd = function()
        return {
          command = "prettierd",
          -- only run when prettierrc is in root
          cwd = require("conform.util").root_file({ ".prettierrc.mjs", ".prettierrc.cjs" }),
          require_cwd = true,
        }
      end,
    },
  },
}
