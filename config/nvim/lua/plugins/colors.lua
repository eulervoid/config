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
        colors.bg = "#111111"
        colors.bg_dark = "#111111"
        colors.bd_dark1 = "#111111"
        colors.bg_float = "#111111"
      end,
      -- on_highlights = function(hl, colors)
      -- hl.TelescopeNormal = {
      --   bg = colors.bg,
      -- }
      -- hl.TelescopeBorder = {
      --   bg = colors.bg,
      --   fg = colors.blue,
      -- }
      -- local prompt = {
      --   bg = colors.bg,
      --   fg = colors.red,
      -- }
      -- hl.TelescopePromptBorder = prompt
      -- hl.TelescopePromptTitle = prompt
      -- end,
    },
    init = function()
      vim.cmd.colorscheme("tokyonight-moon")
    end,
  },
}
