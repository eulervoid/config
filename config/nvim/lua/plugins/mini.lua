return {
  "echasnovski/mini.nvim",
  config = function()
    require("mini.ai").setup({ n_lines = 500 })
    require("mini.surround").setup()
    require("mini.bracketed").setup()
    require("mini.splitjoin").setup()
    -- Replace is on cr instead of gr, which is the prefix for Neovim's LSP mappings.
    -- In visual mode it stays on gr, because cr there would delay a plain c.
    require("mini.operators").setup({ replace = { prefix = "" } })
    require("mini.operators").make_mappings("replace", { textobject = "cr", line = "crr", selection = "gr" })

    require("mini.pairs").setup()
    -- In lisps ' and ` are quote prefixes, not string delimiters, so don't pair them.
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("MiniPairsLisp", { clear = true }),
      pattern = { "scheme", "lisp", "clojure", "fennel", "racket" },
      callback = function(args)
        vim.keymap.set("i", "'", "'", { buffer = args.buf })
        vim.keymap.set("i", "`", "`", { buffer = args.buf })
      end,
    })

    require("mini.notify").setup({
      window = {
        config = {
          anchor = "NE",
          col = vim.o.columns - 2,
          row = 1,
        },
      },
    })
    vim.notify = require("mini.notify").make_notify()
  end,
}
