-- Set lualine as statusline
return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "folke/tokyonight.nvim" },
  opts = {
    options = {
      icons_enabled = true,
      theme = "auto",
      component_separators = "",
      section_separators = "",
      globalstatus = true,
    },
    sections = {
      lualine_a = {
        { "mode", color = { gui = "bold", fg = "#000000" } },
      },
      lualine_b = {
        { "branch" },
        { "diff" },
        { "diagnostics", sources = { "nvim_diagnostic" } },
      },
      lualine_c = {
        { "filename", path = 1 },
      },
      lualine_x = { "encoding", "filetype" },
      lualine_y = {
        { "progress" },
      },
    },
  },
  config = function(_, opts)
    -- Get the colors from tokyonight
    local colors = require("tokyonight.colors").setup()

    local theme = require("lualine.themes.tokyonight")
    -- vim.notify(vim.inspect(colors))
    local nbg = "#131924"
    local ibg = "#141f19"
    local ifg = "#8ca697"
    local vbg = "#1f151f"
    local vfg = "#a5919d"
    local rbg = "#23191b"
    theme.normal.b = { bg = nbg }
    theme.normal.c = { bg = nbg }
    theme.normal.x = { bg = nbg }
    theme.insert.b = { bg = ibg, fg = ifg }
    theme.insert.c = { bg = ibg, fg = ifg }
    theme.insert.x = { bg = ibg, fg = ifg }
    theme.visual.b = { bg = vbg, fg = vfg }
    theme.visual.c = { bg = vbg, fg = vfg }
    theme.visual.x = { bg = vbg, fg = vfg }
    theme.replace.c = { bg = rbg, fg = vfg }
    theme.replace.b = { bg = rbg, fg = vfg }
    theme.replace.x = { bg = rbg, fg = vfg }
    opts.options.theme = theme
    require("lualine").setup(opts)
  end,
}
