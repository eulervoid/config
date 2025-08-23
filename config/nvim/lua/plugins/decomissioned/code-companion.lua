-- AI helper
return {
  "olimorris/codecompanion.nvim",
  event = "VeryLazy",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "hrsh7th/nvim-cmp",
  },
  opts = {
    display = {
      action_palette = {
        provider = "default",   -- "telescope",
      },
      diff = {
        provider = "default",   -- "mini_diff",
      },
    },
    strategies = {
      chat = {
        adapter = "anthropic",
      },
      inline = {
        adapter = "anthropic",
      },
    },
    adapters = {
      anthropic = function()
        return require("codecompanion.adapters").extend("anthropic", {
          env = {
            api_key = 'cmd:op read "op://Personal/Anthropic API Key/credential" --no-newline',
          },
        })
      end,
    },
  },
  config = function(_, opts)
    require("codecompanion").setup(opts)
    vim.cmd([[cab cc CodeCompanion]])
  end,
  keys = {
    { "cc",          group = "CodeCompanion", desc = "CodeCompanion" },
    { "<leader>cca", mode = "n",              "<cmd>CodeCompanionActions<cr>",     desc = "CodeCompanion Actions" },
    { "<leader>ccc", mode = "n",              "<cmd>CodeCompanionChat Toggle<cr>", desc = "CodeCompanion Chat" },
  },
}
