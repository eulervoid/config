return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope-ui-select.nvim",
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
      cond = function()
        return vim.fn.executable("make") == 1
      end,
    },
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
  },
  config = function(_, opts)
    local telescope = require("telescope")
    local builtin = require("telescope.builtin")
    local utils = require("telescope.utils")
    local themes = require("telescope.themes")

    opts.extensions = {
      ["ui-select"] = { themes.get_dropdown({}) },
    }

    telescope.setup(opts)
    pcall(telescope.load_extension, "fzf")
    pcall(telescope.load_extension, "ui-select")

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
    vim.keymap.set("n", "<leader><leader>", find_files, { desc = "Find file" })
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
    vim.keymap.set("n", "<leader>gb", builtin.git_branches, { desc = "Git branch" })
    vim.keymap.set("n", "<leader>gs", builtin.git_status, { desc = "Git status" })
  end,
}
