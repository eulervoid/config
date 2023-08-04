local servers = {
  clangd = {},
  gopls = {},
  pyright = {},
  rust_analyzer = {},
  denols = {
    root_dir = require('lspconfig').util.root_pattern('deno.json', 'deno.jsonc'),
  },
  tsserver = {
    root_dir = require('lspconfig').util.root_pattern('package.json'),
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

local on_attach = function(_, bufnr)
  -- Key mapping helper
  local nmap = function(keys, func, desc)
    if desc then
      desc = 'LSP: ' .. desc
    end
    vim.keymap.set('n', keys, func, { buffer = bufnr, desc = desc })
  end

  nmap('<leader>rn', vim.lsp.buf.rename, 'Rename')
  nmap('<leader>ca', vim.lsp.buf.code_action, 'Code Action')

  nmap('gd', vim.lsp.buf.definition, 'Goto Definition')
  nmap('gr', require('telescope.builtin').lsp_references, 'Goto References')
  nmap('gI', vim.lsp.buf.implementation, 'Goto Implementation')
  nmap('<leader>D', vim.lsp.buf.type_definition, 'Type Definition')
  nmap('<leader>ds', require('telescope.builtin').lsp_document_symbols, 'Document Symbols Picker')
  nmap('<leader>ws', require('telescope.builtin').lsp_dynamic_workspace_symbols, 'Workspace Symbols Picker')

  -- See `:help K` for why this keymap
  nmap('K', vim.lsp.buf.hover, 'Hover Documentation')
  nmap('<C-k>', vim.lsp.buf.signature_help, 'Signature Documentation')

  -- Lesser used LSP functionality
  nmap('gD', vim.lsp.buf.declaration, 'Goto Declaration')
  nmap('<leader>wa', vim.lsp.buf.add_workspace_folder, 'Workspace Add Folder')
  nmap('<leader>wr', vim.lsp.buf.remove_workspace_folder, 'Workspace Remove Folder')
  nmap('<leader>wl', function()
    print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
  end, 'Workspace List Folders')

  -- Create a command `:Format` local to the LSP buffer
  vim.api.nvim_buf_create_user_command(bufnr, 'Format', function(_)
    vim.lsp.buf.format()
  end, { desc = 'Format current buffer with LSP' })
end

local merge = function(a, b)
  for k, v in pairs(b) do a[k] = v end
end

return
{
  'neovim/nvim-lspconfig',
  dependencies = {
    -- Automatically install LSPs to stdpath for neovim
    {
      'williamboman/mason.nvim',
      opts = {}
    },

    {
      'williamboman/mason-lspconfig.nvim',
      config = function(_, opts)
        opts.ensure_installed = vim.tbl_keys(servers)
        local capabilities = require('cmp_nvim_lsp').default_capabilities()
        capabilities.textDocument.completion.completionItem.snippetSupport = false
        local mason_lspconfig = require('mason-lspconfig')
        mason_lspconfig.setup {}
        mason_lspconfig.setup_handlers {
          function(server_name)
            local config = servers[server_name] or {}
            config.capabilities = capabilities
            config.on_attach = on_attach
            require('lspconfig')[server_name].setup(config)
          end,
        }
      end,
      dependencies = {
        -- Additional lua configuration, makes nvim stuff amazing!
        { 'folke/neodev.nvim', opts = {} },
      }
    },

    -- Useful status updates
    {
      'j-hui/fidget.nvim',
      branch = "legacy",
      opts = {
        text = {
          spinner = "circle_halves"
        }
      }
    },

    -- Peek definitions, references, etc
    {
      "dnlhc/glance.nvim",
      opts = {
        theme = {
          enable = true,
          mode = 'auto',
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
      opts = {
        -- configurations go here
      },
    },
  }
}
