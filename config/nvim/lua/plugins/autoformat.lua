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
      javascript = { "oxfmt", "prettierd", stop_after_first = true },
      javascriptreact = { "oxfmt", "prettierd", stop_after_first = true },
      typescript = { "oxfmt", "prettierd", stop_after_first = true },
      typescriptreact = { "oxfmt", "prettierd", stop_after_first = true },
      json = { "oxfmt", "prettierd", stop_after_first = true },
      nix = { "nixfmt" },
      scheme = { "cordial_fmt" },
    },
    formatters = {
      -- cordial's own formatter. `cordial fmt` formats files in place, so conform hands it a copy
      -- of the buffer in a temporary file and reads that back.
      cordial_fmt = {
        command = vim.fn.expand("~/Developer/Projects/cordial/target/release/cordial"),
        args = { "fmt", "$FILENAME" },
        stdin = false,
      },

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
