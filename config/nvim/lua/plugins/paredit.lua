return {
  "julienvincent/nvim-paredit",
  config = function()
    local paredit = require("nvim-paredit")

    -- Wraps with `wrap`, then starts inserting at the head or the tail of the new form.
    local function wrap_then_insert(wrap, placement)
      return function()
        paredit.cursor.place_cursor(wrap("( ", ")"), { placement = placement, mode = "insert" })
      end
    end

    paredit.setup({
      indent = { enabled = true },
      keys = {
        ["<localleader>("] = {
          wrap_then_insert(paredit.wrap.wrap_element_under_cursor, "inner_start"),
          "Wrap element, insert head",
        },
        ["<localleader>)"] = {
          wrap_then_insert(paredit.wrap.wrap_element_under_cursor, "inner_end"),
          "Wrap element, insert tail",
        },
        ["<localleader>i"] = {
          wrap_then_insert(paredit.wrap.wrap_enclosing_form_under_cursor, "inner_start"),
          "Wrap form, insert head",
        },
        ["<localleader>I"] = {
          wrap_then_insert(paredit.wrap.wrap_enclosing_form_under_cursor, "inner_end"),
          "Wrap form, insert tail",
        },
      },
    })

    -- Indent the bodies of patchcord's `poly` and `with-port` like a `define`'s.
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("SchemeLispwords", { clear = true }),
      pattern = "scheme",
      callback = function()
        vim.opt_local.lispwords:append({ "poly", "with-port" })
      end,
    })
  end,
}
