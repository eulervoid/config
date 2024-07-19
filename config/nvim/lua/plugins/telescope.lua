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
      wk.add({
        -- Find
        { "<leader>f",  group = "Find" },
        { "<leader>ff", find_files,           desc = "Find file" },
        { "<leader>fa", find_all,             desc = "Find all" },
        { "<leader>fr", builtin.oldfiles,     desc = "Find recent" },
        { "<leader>fb", builtin.buffers,      desc = "Find buffer" },
        { "<leader>fh", builtin.help_tags,    desc = "Find help tag" },
        { "<leader>fs", builtin.live_grep,    desc = "Find string" },
        { "<leader>fd", builtin.diagnostics,  desc = "Find diagnostic" },
        { "<leader>fk", builtin.keymaps,      desc = "Find keymaps" },
        { "<leader>ft", builtin.treesitter,   desc = "Find treesitter" },
        { "<leader>fp", builtin.builtin,      desc = "Find picker" },
        -- Git
        { "<leader>g",  group = "Git" },
        { "<leader>gc", builtin.git_commits,  desc = "Git commits" },
        { "<leader>gb", builtin.git_bcommits, desc = "Git branch" },
        { "<leader>gs", builtin.git_status,   desc = "Git status" },
      })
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
