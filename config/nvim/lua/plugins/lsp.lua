local servers = function()
  -- efm language configs
  local prettier = require("efmls-configs.formatters.prettier")
  local languages = require("efmls-configs.defaults").languages()
  languages.astro = { prettier }

  return {
    clangd = {},
    gopls = {},
    pyright = {},
    ruff_lsp = {},
    rust_analyzer = {},
    astro = {
      root_dir = require("lspconfig").util.root_pattern("package.json", "tsconfig.json"),
    },
    denols = {
      root_dir = require("lspconfig").util.root_pattern("deno.json", "deno.jsonc"),
    },
    tsserver = {
      root_dir = require("lspconfig").util.root_pattern("package.json"),
      single_file_support = false,
    },
    efm = {
      filetypes = vim.tbl_keys(languages),
      settings = {
        rootMarkers = { ".git/" },
        languages = languages,
      },
      init_options = {
        documentFormatting = true,
        documentRangeFormatting = true,
      },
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

  -- Key mapping helper
  local nmap = function(keys, func, desc)
    vim.keymap.set("n", keys, func, { buffer = bufnr, desc = desc })
  end

  local list_workspace_folders = function()
    print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
  end

  local lsp_restart = function()
    vim.cmd("LspRestart " .. client.id)
  end

  wk.register({
    g = {
      name = "goto",
      d = { vim.lsp.buf.definition, "Definition" },
      t = { vim.lsp.buf.type_definition, "Type definition" },
      r = { telescope_builtin.lsp_references, "References" },
      I = { vim.lsp.buf.implementation, "Implementation" },
      D = { vim.lsp.buf.declaration, "Declaration" },
    },
    K = { vim.lsp.buf.hover, "Hover documentation" },
    ["C-k"] = { vim.lsp.buf.signature_help, "Signature documentation" },
  }, { buffer = bufnr })

  wk.register({
    r = { vim.lsp.buf.rename, "Rename" },
    a = { vim.lsp.buf.code_action, "Code action" },
    w = {
      name = "workspace",
      a = { vim.lsp.buf.add_workspace_folder, "Add folder" },
      r = { vim.lsp.buf.remove_workspace_folder, "Remove folder" },
      l = { list_workspace_folders, "List folders" },
    },
    l = {
      name = "lsp",
      r = { lsp_restart, "Restart" },
      f = { vim.lsp.buf.format, "Format" },
    },
  }, {
    prefix = "<leader>",
    buffer = bufnr,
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
      opts = {},
    },

    {
      "williamboman/mason-lspconfig.nvim",
      config = function(_, opts)
        opts.ensure_installed = vim.tbl_keys(servers())
        local capabilities = require("cmp_nvim_lsp").default_capabilities()
        capabilities.textDocument.completion.completionItem.snippetSupport = false
        local mason_lspconfig = require("mason-lspconfig")
        mason_lspconfig.setup({})
        mason_lspconfig.setup_handlers({
          function(server_name)
            local config = servers()[server_name] or {}
            config.capabilities = capabilities
            config.on_attach = on_attach
            require("lspconfig")[server_name].setup(config)
          end,
        })
      end,
      dependencies = {
        -- Additional lua configuration, makes nvim stuff amazing!
        { "folke/neodev.nvim", opts = {} },
      },
    },

    {
      "creativenull/efmls-configs-nvim",
      version = "v1.x.x",
    },

    -- Useful status updates
    {
      "j-hui/fidget.nvim",
      branch = "legacy",
      opts = {
        text = {
          spinner = "circle_halves",
        },
      },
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
