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

-- Point nixd at this machine's own configuration for option completion.
local config_flake = string.format('(builtins.getFlake "%s")', vim.fn.expand("~/Developer/Config"))
local host = vim.fn.has("mac") == 1 and "darwinConfigurations.namioka" or "nixosConfigurations.nixos"
vim.lsp.config("nixd", {
  settings = {
    nixd = {
      nixpkgs = { expr = config_flake .. ".inputs.nixpkgs.legacyPackages.${builtins.currentSystem}" },
      formatting = { command = { "nixfmt" } },
      options = {
        [vim.fn.has("mac") == 1 and "nix-darwin" or "nixos"] = {
          expr = string.format("%s.%s.options", config_flake, host),
        },
        ["home-manager"] = {
          expr = string.format("%s.%s.options.home-manager.users.type.getSubOptions []", config_flake, host),
        },
      },
    },
  },
})

vim.lsp.config("steel", {
  cmd = { "steel-language-server" },
  filetypes = { "scheme" },
  root_markers = { ".git" },
  cmd_env = {
    STEEL_LSP_HOME = vim.fn.expand("~/Developer/Projects/cordial/editors/steel-lsp"),
  },
})
vim.lsp.enable("steel")

vim.lsp.enable({
  "lua_ls",
  "pyright",
  "ruff",
  "tailwindcss",
  "ts_ls",
  "gopls",
  "rust_analyzer",
  "denols",
  "nixd",
  "nushell",
  "oxlint",
  "zls",
  "gleam",
  "tinymist",
  "hledger_lsp",
  "steel",
  -- only enabled on demand
  -- "harper_ls",
})

vim.diagnostic.config({
  virtual_lines = false,
  virtual_text = false,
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
