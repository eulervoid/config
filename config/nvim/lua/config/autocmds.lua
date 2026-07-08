-- Start treesitter
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("TreeSitterStartGroup", { clear = true }),
  callback = function(args)
    if vim.bo[args.buf].buftype ~= "" then
      return
    end
    pcall(vim.treesitter.start, args.buf)
  end,
})

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("TextYankPostGroup", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
  pattern = "*",
})

-- Auto-refresh neo-tree after git operations
vim.api.nvim_create_autocmd("FocusGained", {
  callback = function()
    vim.schedule(function()
      local success, manager = pcall(require, "neo-tree.sources.manager")
      if success then
        manager.refresh("filesystem")
      end
    end)
  end,
})

-- Hack to clear flash highlights in neotree
vim.api.nvim_create_autocmd("FileType", {
  pattern = "neo-tree",
  callback = function()
    vim.schedule(function()
      vim.keymap.set("n", "<esc>", function()
        return "<esc>"
      end, {
        expr = true,
        buffer = true,
        nowait = true,
      })
    end)
  end,
})

-- Set keybindings on LspAttach
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("LspAttachGroup", { clear = true }),
  callback = function(event)
    local function list_workspace_folders()
      local folders = vim.lsp.buf.list_workspace_folders()
      if #folders == 0 then
        vim.notify("No workspace folders", vim.log.levels.INFO)
        return
      end
      local message = "Workspace folders:\n" .. table.concat(folders, "\n")
      vim.notify(message, vim.log.levels.INFO)
    end

    local lsp_restart = function()
      vim.cmd("LspRestart " .. event.data.client_id)
    end

    local map = function(mode, lhs, rhs, desc)
      local opts = { noremap = true, silent = true, buffer = event.buf, desc = desc }
      vim.keymap.set(mode, lhs, rhs, opts)
    end

    -- Navigation
    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
    map("n", "gd", require("telescope.builtin").lsp_definitions, "Go to definition")
    map("n", "gr", require("telescope.builtin").lsp_references, "Go to references")
    map("n", "gi", require("telescope.builtin").lsp_implementations, "Go to implementation")
    map("n", "gt", require("telescope.builtin").lsp_type_definitions, "Go to type definition")
    map("n", "gci", require("telescope.builtin").lsp_incoming_calls, "Go to incoming calls")
    map("n", "gco", require("telescope.builtin").lsp_outgoing_calls, "Go to outgoing calls")

    -- Information
    map({ "n", "i" }, "<C-k>", vim.lsp.buf.signature_help, "Signature help")

    -- Actions
    map("n", "<leader>a", vim.lsp.buf.code_action, "Code action")
    map("n", "<leader>r", vim.lsp.buf.rename, "Rename")
    map("n", "<leader>lf", vim.lsp.buf.format, "Format")

    -- Codelens
    map({ "n", "v" }, "<leader>cl", vim.lsp.codelens.run, "Run codelens")
    map("n", "<leader>clr", vim.lsp.codelens.refresh, "Refresh codelens")

    -- Workspace
    map("n", "<leader>wl", list_workspace_folders, "List workspace folders")
    map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, "Add workspace folder")
    map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, "Remove workspace folder")

    -- Restart
    map("n", "<leader>lr", lsp_restart, "Restart")
  end,
})
