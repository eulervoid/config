return {
  "folke/which-key.nvim",
  event = "VimEnter",
  ---@class wk.Opts
  opts = { preset = "helix", win = { border = "rounded" } },
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)

    -- Define groups only
    wk.add({
      { "<leader>f", group = "Find" },
      { "<leader>g", group = "Git" },
      { "<leader>c", group = "Code" },
      { "<leader>w", group = "Workspace" },
      { "<leader>s", group = "Swap" },
      { "<leader>l", group = "Lsp" },
    })
  end,
}
