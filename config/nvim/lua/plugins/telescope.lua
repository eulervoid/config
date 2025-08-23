return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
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
          },
        },
        sorting_strategy = "ascending",
      },
      extensions = {
        ["ui-select"] = {
          require("telescope.themes").get_dropdown({}),
        },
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

      -- Find keybindings
      vim.keymap.set("n", "<leader>ff", find_files, { desc = "Find file" })
      vim.keymap.set("n", "<leader>fa", find_all, { desc = "Find all" })
      vim.keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "Find recent" })
      vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffer" })
      vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Find help tag" })
      vim.keymap.set("n", "<leader>fs", builtin.live_grep, { desc = "Find string" })
      vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "Find diagnostic" })
      vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "Find keymaps" })
      vim.keymap.set("n", "<leader>ft", builtin.treesitter, { desc = "Find treesitter" })
      vim.keymap.set("n", "<leader>fp", builtin.builtin, { desc = "Find picker" })
      vim.keymap.set("n", "<leader>fc", builtin.highlights, { desc = "Find highlight" })
      -- Git keybindings
      vim.keymap.set("n", "<leader>gc", builtin.git_commits, { desc = "Git commits" })
      vim.keymap.set("n", "<leader>gb", builtin.git_bcommits, { desc = "Git branch" })
      vim.keymap.set("n", "<leader>gs", builtin.git_status, { desc = "Git status" })
    end,
  },

  {
    "nvim-telescope/telescope-fzf-native.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    build = "make",
    cond = function()
      return vim.fn.executable("make") == 1
    end,
    config = function()
      pcall(require("telescope").load_extension, "fzf")
    end,
  },

  {
    "nvim-telescope/telescope-ui-select.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    config = function()
      pcall(require("telescope").load_extension, "ui-select")
    end,
  },
}
