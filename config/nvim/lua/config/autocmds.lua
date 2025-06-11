-- [[ Highlight on yank ]]
-- See `:help vim.highlight.on_yank()`

vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("TextYankPostGroup", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
  pattern = "*",
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("LspAttachGroup", { clear = true }),
  callback = function(event)
    local wk = require("which-key")

    local list_workspace_folders = function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end

    local lsp_restart = function()
      vim.cmd("LspRestart " .. event.data.client_id)
    end

    wk.add({
      buffer = event.buf,
      { "gK",          vim.lsp.buf.signature_help,          desc = "Signature documentation" },
      { "<c-k>",       vim.lsp.buf.signature_help,          desc = "Signature documentation",    mode = { "i" } },
      { "<leader>cl",  vim.lsp.codelens.run,                desc = "Run Codelens",               mode = { "n", "v" } },
      { "<leader>clr", vim.lsp.codelens.refresh,            desc = "Refresh & Display Codelens", mode = { "n" } },
      { "<leader>cr",  vim.lsp.buf.rename,                  desc = "Rename" },
      { "<leader>ca",  vim.lsp.buf.code_action,             desc = "Code action" },
      { "<leader>w",   group = "Workspace" },
      { "<leader>wa",  vim.lsp.buf.add_workspace_folder,    desc = "Add folder" },
      { "<leader>wr",  vim.lsp.buf.remove_workspace_folder, desc = "Remove folder" },
      { "<leader>wl",  list_workspace_folders,              desc = "List folders" },
      { "<leader>l",   group = "Lsp" },
      { "<leader>lr",  lsp_restart,                         desc = "Restart" },
      { "<leader>lf",  vim.lsp.buf.format,                  desc = "Format" },
    })
  end,
})
