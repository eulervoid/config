return {
  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = {
      defaults = {
        mappings = {
          i = {
            ['<C-u>'] = false,
            ['<C-d>'] = false,
          },
        },
        layout_strategy = "horizontal",
        layout_config = {
          horizontal = {
            prompt_position = "top",
          },
          vertical = {
            prompt_position = "top",
            winblend = 10,
          }
        },
        sorting_strategy = "ascending",
      },
    },
    config = function(_, opts)
      require('telescope').setup(opts)
      vim.keymap.set('n', '<leader>f', require('telescope.builtin').find_files, { desc = 'Files Picker' })
      vim.keymap.set('n', '<leader>r', require('telescope.builtin').oldfiles, { desc = 'Recent Files Picker' })
      vim.keymap.set('n', '<leader>b', require('telescope.builtin').buffers, { desc = 'Buffers Picker' })
      vim.keymap.set('n', '<leader>h', require('telescope.builtin').help_tags, { desc = 'Help Picker' })
      vim.keymap.set('n', '<leader>g', require('telescope.builtin').live_grep, { desc = 'Grep Picker' })
      vim.keymap.set('n', '<leader>d', require('telescope.builtin').diagnostics, { desc = 'Diagnostics Picker' })
      vim.keymap.set('n', '<leader>k', require('telescope.builtin').keymaps, { desc = 'Keymaps Picker' })

      -- Diagnostic keymaps
      vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = "Previous Diagnostic" })
      vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = "Next Diagnostic" })
      vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = "Floating Diagnostic Message" })
      vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = "Diagnostics List" })
    end
  },

  {
    'nvim-telescope/telescope-fzf-native.nvim',
    build = 'make',
    cond = function()
      return vim.fn.executable 'make' == 1
    end,
    config = function()
      pcall(require('telescope').load_extension, 'fzf')
    end
  },
}
