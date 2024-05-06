return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      defaults = {
        mappings = {
          i = {
            ["<C-u>"] = false,
            ["<C-d>"] = false,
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
      require("telescope").setup(opts)
      local builtin = require("telescope.builtin")
      local utils = require("telescope.utils")

      local find_files = function()
        local _, ret = utils.get_os_command_output({ "git", "rev-parse", "--is-inside-work-tree" })
        if ret == 0 then
          builtin.git_files({
            show_untracked = true,
          })
        else
          builtin.find_files()
        end
      end

      local find_all = function()
        builtin.find_files({
          prompt_title = "Find Files (All)",
          no_ignore = true,
          hidden = true,
        })
      end

      local wk = require("which-key")
      wk.register({
        f = {
          name = "Find",
          f = { find_files, "Find file" },
          a = { find_all, "Find all" },
          r = { builtin.oldfiles, "Find recent" },
          b = { builtin.buffers, "Find buffer" },
          h = { builtin.help_tags, "Find help tag" },
          s = { builtin.live_grep, "Find string" },
          d = { builtin.diagnostics, "Find diagnostic" },
          k = { builtin.keymaps, "Find keymaps" },
          t = { builtin.treesitter, "Find treesitter" },
          p = { builtin.builtin, "Find picker" },
        },
        g = {
          name = "Git",
          c = { builtin.git_commits, "Git commits" },
          b = { builtin.git_bcommits, "Git branch" },
          s = { builtin.git_status, "Git status" },
        },
      }, { prefix = "<leader>" })

      -- Diagnostic keymaps
      vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
      vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
      vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Floating diagnostic message" })
      vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics list" })
    end
  },

  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
    cond = function()
      return vim.fn.executable "make" == 1
    end,
    config = function()
      pcall(require("telescope").load_extension, "fzf")
    end
  },
}
