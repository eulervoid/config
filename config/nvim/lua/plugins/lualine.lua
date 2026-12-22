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
        { "branch", color = { gui = "bold" } },
        { "diff" },
        { "diagnostics", sources = { "nvim_diagnostic" } },
      },
      lualine_c = {
        { "filename", path = 1 },
      },
      -- cmdheight = 0 leaves no room for these, so show them here:
      -- "%S" is the pending command (d3, "a, ...; needs showcmdloc = "statusline")
      lualine_x = {
        {
          function()
            local reg = vim.fn.reg_recording()
            return reg ~= "" and ("recording @" .. reg) or ""
          end,
          color = { fg = "#ff9e64", gui = "bold" },
        },
        "%S",
        "encoding",
        "filetype",
      },
      lualine_y = {
        { "progress" },
      },
    },
  },
  config = function(_, opts)
    -- Get the colors from tokyonight
    local colors = require("tokyonight.colors").setup()
    local theme = require("lualine.themes.tokyonight")
    -- Customize theme
    local nbg = "#131924"
    local ibg = "#141f19"
    local ifg = "#8ca697"
    local vbg = "#1f151f"
    local vfg = "#a5919d"
    local rbg = "#23191b"
    theme.normal.b = { bg = nbg, fg = colors.blue }
    theme.normal.c = { bg = nbg }
    theme.normal.x = { bg = nbg }
    theme.insert.b = { bg = ibg, fg = colors.green }
    theme.insert.c = { bg = ibg, fg = ifg }
    theme.insert.x = { bg = ibg, fg = ifg }
    theme.visual.b = { bg = vbg, fg = colors.purple }
    theme.visual.c = { bg = vbg, fg = vfg }
    theme.visual.x = { bg = vbg, fg = vfg }
    theme.replace.b = { bg = rbg, fg = colors.red }
    theme.replace.c = { bg = rbg, fg = vfg }
    theme.replace.x = { bg = rbg, fg = vfg }
    opts.options.theme = theme
    require("lualine").setup(opts)
    -- lualine doesn't refresh on these by itself (it would lag up to 1s).
    -- On RecordingLeave reg_recording() still returns the register, so defer the refresh.
    vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
      callback = function()
        vim.schedule(function()
          require("lualine").refresh({ place = { "statusline" } })
        end)
      end,
    })
  end,
}
