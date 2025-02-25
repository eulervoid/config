---@param parser_config table<string, ParserInfo>
local function add_d2(parser_config)
  parser_config.d2 = {
    install_info = {
      url = "https://github.com/ravsii/tree-sitter-d2",
      files = { "src/parser.c" },
      branch = "main"
    },
    filetype = "d2",
    maintainers = {},
  }

  vim.filetype.add({
    extension = {
      d2 = function()
        return "d2", function(bufnr)
          vim.bo[bufnr].commentstring = "# %s"
        end
      end,
    },
  })
end

-- Highlight, edit, and navigate code
return {
  'nvim-treesitter/nvim-treesitter',
  dependencies = {
    'nvim-treesitter/nvim-treesitter-textobjects',
  },
  build = ":TSUpdate",
  version = false,
  event = { "BufReadPost", "BufNewFile" },
  ---@type TSConfig
  opts = {
    -- Add languages to be installed here that you want installed for treesitter
    ignore_install = {},
    sync_install = false,
    modules = {},
    ensure_installed = {
      'c',
      'cpp',
      'go',
      'lua',
      'luadoc',
      'python',
      'html',
      'css',
      'javascript',
      'rust',
      'tsx',
      'typescript',
      'vim',
      'vimdoc',
      'ledger',
      'markdown',
      'markdown_inline',
      'kdl',
      'yaml',
      'astro',
      'json',
      'nix',
      'regex',
    },
    auto_install = false,
    highlight = { enable = true },
    indent = { enable = true, disable = { 'python' } },
    incremental_selection = {
      enable = true,
      keymaps = {
        init_selection = '<c-space>',
        node_incremental = '<c-space>',
        scope_incremental = '<c-s>',
        node_decremental = '<bs>',
      },
    },
  },
  ---@param opts TSConfig
  config = function(_, opts)
    require('nvim-treesitter.configs').setup(opts)
    local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
    add_d2(parser_config)
  end,
}
