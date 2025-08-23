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
    local list_workspace_folders = function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end

    local lsp_restart = function()
      vim.cmd("LspRestart " .. event.data.client_id)
    end

    -- LSP keybindings
    vim.keymap.set("n", "gK", vim.lsp.buf.signature_help, { buffer = event.buf, desc = "Signature documentation" })
    vim.keymap.set("i", "<c-k>", vim.lsp.buf.signature_help, { buffer = event.buf, desc = "Signature documentation" })
    vim.keymap.set({ "n", "v" }, "<leader>cl", vim.lsp.codelens.run, { buffer = event.buf, desc = "Run Codelens" })
    vim.keymap.set("n", "<leader>clr", vim.lsp.codelens.refresh, { buffer = event.buf, desc = "Refresh & Display Codelens" })
    vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { buffer = event.buf, desc = "Rename" })
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = event.buf, desc = "Code action" })
    vim.keymap.set("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, { buffer = event.buf, desc = "Add folder" })
    vim.keymap.set("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, { buffer = event.buf, desc = "Remove folder" })
    vim.keymap.set("n", "<leader>wl", list_workspace_folders, { buffer = event.buf, desc = "List folders" })
    vim.keymap.set("n", "<leader>lr", lsp_restart, { buffer = event.buf, desc = "Restart" })
    vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { buffer = event.buf, desc = "Format" })
  end,
})
