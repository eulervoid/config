vim.filetype.add({
  extension = {
    journal = "ledger",
    hledger = "ledger",
    ledger = "ledger",
  },
})

vim.lsp.config("hledger_lsp", {
  cmd = { "hledger-lsp" },
  filetypes = { "ledger" },
  root_markers = { ".git" },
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
  "harper_ls",
  "tinymist",
  "hledger_lsp",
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
