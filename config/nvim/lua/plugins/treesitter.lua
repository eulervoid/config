-- Highlight, edit, and navigate code
return {
  'nvim-treesitter/nvim-treesitter',
  dependencies = {
    'nvim-treesitter/nvim-treesitter-textobjects',
  },
  build = ":TSUpdate",
  opts = {
    -- Add languages to be installed here that you want installed for treesitter
    ensure_installed = {
      'c',
      'cpp',
      'go',
      'lua',
      'python',
      'rust',
      'tsx',
      'typescript',
      'vim',
      'ledger',
      'markdown_inline',
      'kdl',
      'nix'
    },
    -- Autoinstall languages that are not installed. Defaults to false (but you can change for yourself!)
    auto_install = false,
    highlight = { enable = true },
    indent = { enable = true, disable = { 'python' } },
    incremental_selection = {
      enable = true,
      keymaps = {
        init_selection = '<c-space>',
        node_incremental = '<c-space>',
        scope_incremental = '<c-s>',
        node_decremental = '<M-space>',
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
}
-- -- [[ Configure Treesitter ]]
-- -- See `:help nvim-treesitter`
-- require('nvim-treesitter.configs').setup {
--   -- Add languages to be installed here that you want installed for treesitter
--   ensure_installed = {
--     'c',
--     'cpp',
--     'go',
--     'lua',
--     'python',
--     'rust',
--     'tsx',
--     'typescript',
--     'vim',
--     'ledger',
--     'markdown_inline',
--     'kdl',
--     'nix'
--   },
--
--   -- Autoinstall languages that are not installed. Defaults to false (but you can change for yourself!)
--   auto_install = false,
--
--   highlight = { enable = true },
--   indent = { enable = true, disable = { 'python' } },
--   incremental_selection = {
--     enable = true,
--     keymaps = {
--       init_selection = '<c-space>',
--       node_incremental = '<c-space>',
--       scope_incremental = '<c-s>',
--       node_decremental = '<M-space>',
--     },
--   },
--   textobjects = {
--     select = {
--       enable = true,
--       lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
--       keymaps = {
--         -- You can use the capture groups defined in textobjects.scm
--         ['tap'] = '@parameter.outer',
--         ['tip'] = '@parameter.inner',
--         ['taf'] = '@function.outer',
--         ['tif'] = '@function.inner',
--         ['tac'] = '@class.outer',
--         ['tic'] = '@class.inner',
--       },
--     },
--     move = {
--       enable = true,
--       set_jumps = true, -- whether to set jumps in the jumplist
--       goto_next_start = {
--         ['mf'] = '@function.outer',
--         ['mc'] = '@class.outer',
--       },
--       goto_previous_start = {
--         ['Mf'] = '@function.outer',
--         ['Mc'] = '@class.outer',
--       },
--       goto_previous_end = {
--         ['Mfe'] = '@function.outer',
--         ['Mce'] = '@class.outer',
--       },
--     },
--     swap = {
--       enable = true,
--       swap_next = {
--         ['<leader>a'] = '@parameter.inner',
--       },
--       swap_previous = {
--         ['<leader>A'] = '@parameter.inner',
--       },
--     },
--   },
-- }
--
