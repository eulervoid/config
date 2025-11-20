return {
  "saghen/blink.cmp",
  dependencies = {
    -- provides snippets for the snippet source
    "rafamadriz/friendly-snippets",
    -- blink.cmp sources compatibility layer
    {
      "saghen/blink.compat",
      version = "2.*",
      lazy = true,
      opts = {},
    },
    -- ai autocomplete
    {
      "supermaven-inc/supermaven-nvim",
      opts = {
        disable_inline_completion = true, -- disables inline completion for use with cmp
        disable_keymaps = true, -- disables built in keymaps for more manual control
      },
    },
  },

  version = "1.*",

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
    -- 'super-tab' for mappings similar to vscode (tab to accept)
    -- 'enter' for enter to accept
    -- 'none' for no mappings
    --
    -- All presets have the following mappings:
    -- C-space: Open menu or open docs if already open
    -- C-n/C-p or Up/Down: Select next/previous item
    -- C-e: Hide menu
    -- C-k: Toggle signature help (if signature.enabled = true)
    --
    -- See :h blink-cmp-config-keymap for defining your own keymap
    keymap = { preset = "default" },

    appearance = {
      nerd_font_variant = "mono",
    },

    -- (Default) Only show the documentation popup when manually triggered
    completion = {
      ghost_text = { enabled = false },
      documentation = {
        -- draw = function(opts)
        --   if opts.item and opts.item.documentation and opts.item.documentation.value then
        --     local out = require("pretty_hover.parser").parse(opts.item.documentation.value)
        --     opts.item.documentation.value = out:string()
        --   end
        --   opts.default_implementation(opts)
        -- end,
        auto_show = false,
      },
      menu = {
        draw = {
          treesitter = { "lsp" },
          columns = { { "kind_icon", "label", "label_description", gap = 1 } },
          components = {
            kind_icon = {
              text = function(ctx)
                local icon = ctx.kind_icon
                if ctx.source_id == "supermaven" then
                  local dev_icon, _ = require("nvim-web-devicons").get_icon("ai")
                  if dev_icon then
                    icon = dev_icon
                  end
                end
                return icon
              end,
              highlight = function(ctx)
                if ctx.source_id == "supermaven" then
                  return "BlinkCmpKindSupermaven"
                end
                return ctx.kind_hl
              end,
            },
            label_description = {
              highlight = "Comment",
            },
            label = {
              text = function(ctx)
                return require("colorful-menu").blink_components_text(ctx)
              end,
              highlight = function(ctx)
                return require("colorful-menu").blink_components_highlight(ctx)
              end,
            },
          },
        },
      },
    },

    sources = {
      default = { "lsp", "path", "supermaven", "snippets", "buffer" },
      providers = {
        supermaven = {
          name = "supermaven",
          module = "blink.compat.source",
        },
      },
    },

    fuzzy = { implementation = "prefer_rust_with_warning" },
  },
  opts_extend = { "sources.default" },
}
