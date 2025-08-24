return {
  "echasnovski/mini.nvim",
  config = function()
    require("mini.ai").setup({ n_lines = 500 })
    require("mini.surround").setup()
    require("mini.bracketed").setup()
    require("mini.splitjoin").setup()
    require("mini.operators").setup()

    require("mini.notify").setup({
      window = {
        config = {
          anchor = "NE",
          col = vim.o.columns - 1,
          row = 0,
        },
      },
    })
    vim.notify = require("mini.notify").make_notify()
  end,
}
