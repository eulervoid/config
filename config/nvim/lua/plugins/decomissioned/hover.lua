local lsp_renames = {
  { from = "ts_ls", to = "ts" },
  { from = "tailwindcss", to = "tw" },
  { from = "lua_ls", to = "lua" },
  { from = "nil_ls", to = "nix" },
  { from = "gopls", to = "go" },
  { from = "nushell", to = "nu" },
  { from = "pyright", to = "py" },
  { from = "rust_analyzer", to = "rs" },
}

local providers_patched = false

local function patch_lsp_providers()
  if providers_patched then
    return
  end

  local ok, lsp_provider_group = pcall(require, "hover.providers.lsp")
  if not ok or not lsp_provider_group.providers then
    return
  end

  local new_providers = {}
  local used = {}

  -- Update providers
  for _, rename in ipairs(lsp_renames) do
    for _, provider in ipairs(lsp_provider_group.providers) do
      if provider.name == rename.from then
        provider.name = rename.to
        table.insert(new_providers, provider)
        used[provider] = true
        break
      end
    end
  end

  -- Add remaining providers
  for _, provider in ipairs(lsp_provider_group.providers) do
    if not used[provider] then
      table.insert(new_providers, provider)
    end
  end

  lsp_provider_group.providers = new_providers
  providers_patched = true
end

-- Nice hovering
return {
  "lewis6991/hover.nvim",
  lazy = false,
  --- @type Hover.UserConfig
  opts = {
    title = true,
    providers = {
      "hover.providers.lsp",
      "hover.providers.diagnostic",
      -- 'hover.providers.gh'
      -- 'hover.providers.gh_user'
      -- 'hover.providers.jira'
      -- 'hover.providers.dap'
      -- 'hover.providers.fold_preview'
      -- 'hover.providers.man'
      -- 'hover.providers.dictionary'
    },
    mouse_providers = {
      "hover.providers.lsp",
    },
    preview_opts = {
      border = "single",
    },
    preview_window = false,
    mouse_delay = 1000,
  },
  config = function(_, opts)
    require("hover").config(opts)
    -- Mouse support
    -- vim.keymap.set("n", "<MouseMove>", require("hover").mouse, { desc = "Hover (mouse)" })
    -- vim.o.mousemoveevent = true
  end,
  keys = {
    {
      "kK",
      function(opts)
        patch_lsp_providers()
        require("hover").open(opts)
      end,
      desc = "Hover",
      mode = "n",
    },
  },
}
