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
      -- Disable LSP formatting on save for languages that don't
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
        lsp_format = disable_filetypes[vim.bo[bufnr].filetype] and "never" or "fallback",
      }
    end,
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff_format", "ruff_organize_imports" },
      -- prettierd only runs in projects with a prettier config, everything else gets oxfmt
      javascript = { "prettierd", "oxfmt", stop_after_first = true },
      javascriptreact = { "prettierd", "oxfmt", stop_after_first = true },
      typescript = { "prettierd", "oxfmt", stop_after_first = true },
      typescriptreact = { "prettierd", "oxfmt", stop_after_first = true },
      json = { "prettierd", "oxfmt", stop_after_first = true },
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

      -- skip unless a prettier config is found
      prettierd = { require_cwd = true },
    },
  },
}
