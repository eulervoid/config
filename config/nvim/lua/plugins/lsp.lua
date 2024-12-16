local servers = function()
  return {
    clangd = {},
    gopls = {},
    pyright = {},
    ruff = {},
    rust_analyzer = {},
    astro = {
      root_dir = require("lspconfig").util.root_pattern("package.json", "tsconfig.json"),
    },
    denols = {
      root_dir = require("lspconfig").util.root_pattern("deno.json", "deno.jsonc"),
    },
    ts_ls = {
      root_dir = require("lspconfig").util.root_pattern("package.json"),
      single_file_support = false,
    },
    biome = {
      root_dir = require("lspconfig").util.root_pattern("biome.json", "biome.jsonc"),
      single_file_support = false,
    },
    lua_ls = {
      settings = {
        Lua = {
          workspace = { checkThirdParty = false },
          telemetry = { enable = false },
          format = {
            enable = true,
            defaultConfig = {
              indent_style = "space",
              indent_size = "2",
            },
          },
        },
      },
    },
  }
end

local on_attach = function(client, bufnr)
  local wk = require("which-key")
  local telescope_builtin = require("telescope.builtin")

  local list_workspace_folders = function()
    print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
  end

  local lsp_restart = function()
    vim.cmd("LspRestart " .. client.id)
  end

  wk.add({
    buffer = bufnr,
    { "g",           group = "Go to" },
    { "gd",          telescope_builtin.lsp_definitions,      desc = "Definition" },
    { "gt",          telescope_builtin.lsp_type_definitions, desc = "Type definition" },
    { "gr",          telescope_builtin.lsp_references,       desc = "References" },
    { "gI",          telescope_builtin.lsp_implementation,   desc = "Implementation" },
    { "gD",          vim.lsp.buf.declaration,                desc = "Declaration" },
    -- { "K",          vim.lsp.buf.hover,                      desc = "Hover documentation" },
    { "gK",          vim.lsp.buf.signature_help,             desc = "Signature documentation" },
    { "<c-k>",       vim.lsp.buf.signature_help,             desc = "Signature documentation",    mode = { "i" } },
    { "<leader>cl",  vim.lsp.codelens.run,                   desc = "Run Codelens",               mode = { "n", "v" } },
    { "<leader>clr", vim.lsp.codelens.refresh,               desc = "Refresh & Display Codelens", mode = { "n" } },
    { "<leader>cr",  vim.lsp.buf.rename,                     desc = "Rename" },
    { "<leader>ca",  vim.lsp.buf.code_action,                desc = "Code action" },
    { "<leader>w",   group = "Workspace" },
    { "<leader>wa",  vim.lsp.buf.add_workspace_folder,       desc = "Add folder" },
    { "<leader>wr",  vim.lsp.buf.remove_workspace_folder,    desc = "Remove folder" },
    { "<leader>wl",  list_workspace_folders,                 desc = "List folders" },
    { "<leader>l",   group = "Lsp" },
    { "<leader>lr",  lsp_restart,                            desc = "Restart" },
    { "<leader>lf",  vim.lsp.buf.format,                     desc = "Format" },
  })

  -- Create a command `:Format` local to the LSP buffer
  vim.api.nvim_buf_create_user_command(bufnr, "Format", function(_)
    vim.lsp.buf.format()
  end, { desc = "Format current buffer with LSP" })
end

return {
  "neovim/nvim-lspconfig",
  dependencies = {
    -- Automatically install LSPs to stdpath for neovim
    {
      "williamboman/mason.nvim",
      config = true,
    },

    {
      "williamboman/mason-lspconfig.nvim",
      config = function(_, opts)
        local capabilities = vim.lsp.protocol.make_client_capabilities()
        capabilities = vim.tbl_deep_extend("force", capabilities, require("cmp_nvim_lsp").default_capabilities())
        -- capabilities.textDocument.completion.completionItem.snippetSupport = false
        require("mason-tool-installer").setup({ ensure_installed = vim.tbl_keys(servers() or {}) })
        require("mason-lspconfig").setup({
          handlers = {
            function(server_name)
              local config = servers()[server_name] or {}
              config.capabilities = capabilities
              config.on_attach = on_attach
              require("lspconfig")[server_name].setup(config)
            end,
          },
        })
      end,
      dependencies = {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        {
          -- Set lua lsp up for config development
          "folke/lazydev.nvim",
          ft = "lua", -- only load on lua files
          opts = {
            library = {
              -- See the configuration section for more details
              -- Load luvit types when the `vim.uv` word is found
              { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
          },
        },
      },
    },

    -- Useful status updates
    {
      "j-hui/fidget.nvim",
      opts = {},
    },

    -- Peek definitions, references, etc
    {
      "dnlhc/glance.nvim",
      opts = {
        theme = {
          enable = true,
          mode = "auto",
        },
      },
    },

    -- LSP based breadcrumb
    {
      "utilyre/barbecue.nvim",
      name = "barbecue",
      version = "*",
      dependencies = {
        "SmiteshP/nvim-navic",
        "nvim-tree/nvim-web-devicons",
      },
      opts = {},
    },
  },
}
