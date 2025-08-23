local bg = "#111111"

return {
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      style = "night",
      styles = {
        sidebar = "dark",
        floats = "dark",
      },
      on_colors = function(colors)
        colors.bg = bg
        colors.bg_dark = bg
        colors.bd_dark1 = bg
        colors.bg_float = bg
      end,
      on_highlights = function(highlights, colors)
        -- Explicitly set Neotree highlights
        highlights.NeoTreeNormal = { bg = colors.bg }
        highlights.NeoTreeNormalNC = { bg = colors.bg }
        highlights.NeoTreeEndOfBuffer = { bg = colors.bg, fg = colors.bg }
        highlights.NeoTreeSignColumn = { bg = colors.bg }
        highlights.CursorLine = { bg = "#1a1b2d" }
      end,
    },
    init = function()
      vim.cmd.colorscheme("tokyonight-moon")
    end,
  },
}
