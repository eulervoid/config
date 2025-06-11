-- Set lualine as statusline
return {
  "nvim-lualine/lualine.nvim",
  opts = {
    options = {
      icons_enabled = true,
      theme = "auto",
      component_separators = "",
      section_separators = "",
      globalstatus = true,
    },
    sections = {
      lualine_a = { { "mode", color = { gui = "bold" } } },
      lualine_c = { { "filename", path = 1 } },
      lualine_z = { { "location", color = { gui = "bold" } } },
      lualine_x = { "encoding", "filetype" },
    },
  },
}
