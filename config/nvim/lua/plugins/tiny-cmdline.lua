return {
  "rachartier/tiny-cmdline.nvim",
  init = function()
    vim.o.cmdheight = 0
    require("vim._core.ui2").enable({
      -- Route messages (":w" written, search wrap/not found, ...) to the ephemeral
      -- msg float instead of the bottom cmdline row, so that row is never shown.
      msg = { targets = "msg" },
    })
  end,
  config = function()
    local cmdline = require("tiny-cmdline")
    ---@diagnostic disable: missing-fields
    cmdline.setup({
      width = { value = "70%" },
      on_reposition = cmdline.adapters.blink,
      -- native_types = {}, -- show search in the floating window too
    })
    ---@diagnostic enable: missing-fields
  end,
}
