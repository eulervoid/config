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
    textobjects = {
      select = {
        enable = true,
        lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
        keymaps = {
          -- You can use the capture groups defined in textobjects.scm
          ['tap'] = '@parameter.outer',
          ['tip'] = '@parameter.inner',
          ['taf'] = '@function.outer',
          ['tif'] = '@function.inner',
          ['tac'] = '@class.outer',
          ['tic'] = '@class.inner',
        },
      },
      move = {
        enable = true,
        set_jumps = true, -- whether to set jumps in the jumplist
        goto_next_start = {
          ['mf'] = '@function.outer',
          ['mc'] = '@class.outer',
        },
        goto_previous_start = {
          ['Mf'] = '@function.outer',
          ['Mc'] = '@class.outer',
        },
        goto_previous_end = {
          ['Mfe'] = '@function.outer',
          ['Mce'] = '@class.outer',
        },
      },
      swap = {
        enable = true,
        swap_next = {
          ['<leader>a'] = '@parameter.inner',
        },
        swap_previous = {
          ['<leader>A'] = '@parameter.inner',
        },
      },
    },
  },
  ---@param opts TSConfig
  config = function(_, opts)
    require('nvim-treesitter.configs').setup(opts)
  end,
}
