-- Nice hovering
return {
  "lewis6991/hover.nvim",
  lazy = false,
  opts = {
    init = function()
      -- Require providers
      require("hover.providers.lsp")
      require("hover.providers.diagnostic")
      -- require('hover.providers.gh')
      -- require('hover.providers.gh_user')
      -- require('hover.providers.jira')
      -- require('hover.providers.dap')
      -- require('hover.providers.fold_preview')
      -- require('hover.providers.man')
      -- require('hover.providers.dictionary')
    end,
    preview_opts = {
      border = "single",
    },
    preview_window = false,
    title = true,
    mouse_providers = {
      "LSP",
    },
    mouse_delay = 1000,
  },
  config = function(_, opts)
    require("hover").setup(opts)
    -- Mouse support
    -- vim.keymap.set("n", "<MouseMove>", require("hover").hover_mouse, { desc = "hover.nvim (mouse)" })
    -- vim.o.mousemoveevent = true
  end,
  keys = {
    {
      "K",
      function(opts)
        require("hover").hover(opts)
      end,
      desc = "Hover",
      mode = "n",
    },
    {
      "gK",
      function(opts)
        require("hover").hover_select(opts)
      end,
      desc = "Hover (select)",
      mode = "n",
    },
    {
      "<c-p>",
      function(opts)
        require("hover").hover_switch("previous", opts)
      end,
      desc = "Hover (previous source)",
      mode = "n",
    },
    {
      "<c-n>",
      function(opts)
        require("hover").hover_switch("next", opts)
      end,
      desc = "Hover (next source)",
      mode = "n",
    },
  },
}
