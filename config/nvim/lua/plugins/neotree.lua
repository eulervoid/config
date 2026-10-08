return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      use_libuv_file_watcher = true,
      close_if_last_window = true,
      window = {
        mappings = {
          ["<space>"] = "noop",
          ["f"] = "noop", -- disable search
        },
      },
    },
  },
  {
    -- use custom lsp-file-operations for now, until PR is merged
    -- the log rotation timer leaked a file descriptor every 30s
    "antosha417/nvim-lsp-file-operations",
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- makes sure that this loads after Neo-tree.
      "nvim-neo-tree/neo-tree.nvim",
    },
    config = function()
      require("lsp-file-operations").setup()
    end,
  },
  {
    "s1n7ax/nvim-window-picker",
    version = "2.*",
    config = function()
      require("window-picker").setup({
        hint = "floating-letter",
        show_prompt = false,
        filter_rules = {
          include_current_win = false,
          autoselect_one = true,
          -- filter using buffer options
          bo = {
            filetype = { "neo-tree", "neo-tree-popup", "notify", "help" },
            buftype = { "terminal", "quickfix", "help" },
          },
        },
      })
    end,
  },
}
