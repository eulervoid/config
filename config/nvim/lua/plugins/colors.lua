local bg = "#101011"
local bg_dark = "#0b0b0b"
local bg_light = "#15151f"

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
        colors.bg_float = bg_dark
        colors.border_highlight = "#34889d"
      end,
      on_highlights = function(highlights, colors)
        -- Explicitly set Neotree highlights
        highlights.NeoTreeNormal = { bg = colors.bg }
        highlights.NeoTreeNormalNC = { bg = colors.bg }
        highlights.NeoTreeEndOfBuffer = { bg = colors.bg, fg = colors.bg }
        highlights.NeoTreeSignColumn = { bg = colors.bg }
        highlights.CursorLine = { bg = bg_light }
        -- Set the highlight group to use bold without color change
        highlights.BlinkCmpLabelMatch = { bold = true, bg = "#0a0a0a", fg = nil }
        highlights.BlinkCmpScrollBarGutter = { bg = bg_light }
        highlights.WhichKeyNormal = { bg = colors.bg_float }
        highlights.WhichKeyTitle = { bg = colors.bg_float, fg = colors.orange }
      end,
    },
    init = function()
      vim.cmd.colorscheme("tokyonight-moon")
    end,
  },
}
