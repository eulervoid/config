vim.filetype.add({
  extension = {
    hledger = "hledger",
    journal = "hledger",
    rules = "hledger",
  },
})

vim.lsp.config("hledger_lsp", {
  cmd = { "hledger-lsp" },
  filetypes = { "hledger" },
  root_markers = { ".git" },
  single_file_support = true,
})

vim.lsp.config("oxlint", {
  cmd = { "oxlint", "--lsp" },
})

vim.lsp.enable({
  "lua_ls",
  "pyright",
  "ruff",
  "tailwindcss",
  "ts_ls",
  "gopls",
  "rust_analyzer",
  "denols",
  "nil_ls",
  "nushell",
  "biome",
  "oxlint",
  "zls",
  "gleam",
  "tinymist",
  "hledger_lsp",
  -- only enabled on demand
  -- "harper_ls",
})

vim.diagnostic.config({
  virtual_lines = true,
  -- virtual_text = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = true,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "▪︎",
      [vim.diagnostic.severity.WARN] = "▪︎",
      [vim.diagnostic.severity.INFO] = "▪︎",
      [vim.diagnostic.severity.HINT] = "▪︎",
    },
    numhl = {
      [vim.diagnostic.severity.ERROR] = "ErrorMsg",
      [vim.diagnostic.severity.WARN] = "WarningMsg",
    },
  },
})
