return {
  "rachartier/tiny-cmdline.nvim",
  init = function()
    vim.o.cmdheight = 0
    require("vim._core.ui2").enable({
      -- Route messages (":w" written, search wrap/not found, ...) to the ephemeral
      -- msg float instead of the bottom cmdline row, so that row is never shown.
      -- confirm() goes to "cmd" so ui2 moves the question into the dialog when the
      -- prompt opens; otherwise it can land in the msg float (neovim/neovim#42154).
      msg = { targets = { default = "msg", confirm = "cmd" } },
    })
  end,
  config = function()
    local cmdline = require("tiny-cmdline")
    ---@diagnostic disable: missing-fields
    cmdline.setup({
      width = { value = "70%" },
      on_reposition = cmdline.adapters.blink,
      -- Center search (/ ?) too. Needs nvim 0.13+: before that, ui2 resized the
      -- windows for a cmdline taller than cmdheight=0, leaving a row at the bottom.
      native_types = {},
      -- Center confirm(), :s///c, inputlist() etc. too, with the question/list
      -- stacked directly above the prompt in the same style.
      native_dialogs = false,
      stack_dialog = true,
    })
    ---@diagnostic enable: missing-fields
  end,
}
