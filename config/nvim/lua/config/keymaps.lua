vim.keymap.set({ "n", "v" }, "<space>", "<nop>", { silent = true })

-- Remap for dealing with word wrap
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Better escape using jk in insert and terminal mode
vim.keymap.set("i", "jk", "<esc>")
vim.keymap.set("t", "jk", "<C-\\><C-n>")

-- Better indent
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

-- New lines without insert mode. Only in normal files, so that <CR> still
-- jumps to the entry in quickfix/location lists and runs the line in q:
local function new_line(keys, fallback)
  return function()
    return vim.bo.buftype == "" and keys or fallback
  end
end
vim.keymap.set("n", "<CR>", new_line("o<Esc>", "<CR>"), { expr = true, desc = "New line below" })
vim.keymap.set("n", "<S-CR>", new_line("O<Esc>", "<S-CR>"), { expr = true, desc = "New line above" })

-- Fast buffer switching
vim.keymap.set("n", "<S-l>", ":bnext<cr>")
vim.keymap.set("n", "<S-h>", ":bprev<cr>")

-- Move selected line / block of text in visual mode
vim.keymap.set("x", "K", ":move '<-2<CR>gv-gv")
vim.keymap.set("x", "J", ":move '>+1<CR>gv-gv")

-- Disable arrow keys to finally get used to hjkl
vim.keymap.set("n", "<left>", "<nop>")
vim.keymap.set("n", "<right>", "<nop>")
vim.keymap.set("n", "<up>", "<nop>")
vim.keymap.set("n", "<down>", "<nop>")

-- Diagnostics
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics list" })

-- Virtual lines, swapped with tiny-inline-diagnostic so a diagnostic isn't shown twice
local function toggle_virtual_lines()
  local config = vim.diagnostic.config()
  if config and config.virtual_lines then
    vim.diagnostic.config({ virtual_lines = false })
    require("tiny-inline-diagnostic").enable()
    vim.notify("[toggle:disabled] virtual lines")
  else
    require("tiny-inline-diagnostic").disable()
    vim.diagnostic.config({ virtual_lines = true })
    vim.notify("[toggle:enabled] virtual lines")
  end
end
vim.keymap.set("n", "<leader>uv", toggle_virtual_lines, {
  desc = "Toggle virtual lines",
})

-- Harper
local function toggle_harper_ls()
  local clients = vim.lsp.get_clients({ name = "harper_ls" })
  if #clients > 0 then
    vim.lsp.enable("harper_ls", false)
    vim.notify("[toggle:disabled] harper-ls")
  else
    vim.lsp.enable("harper_ls", true)
    vim.notify("[toggle:enabled] harper-ls")
  end
end
vim.keymap.set("n", "<leader>us", toggle_harper_ls, {
  desc = "Toggle harper-ls",
})

-- Neotree
vim.keymap.set("n", "<leader>t", ":Neotree filesystem reveal toggle<CR>", { desc = "Neotree" })

-- Clear highlights on <esc> while still triggering <esc> key
-- (needed so that e.g. flash can still handle it)
vim.keymap.set("n", "<esc>", function()
  vim.schedule(function()
    -- Close floating windows
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_is_valid(win) then
        local ok, config = pcall(vim.api.nvim_win_get_config, win)
        if ok and config.relative ~= "" then
          pcall(vim.api.nvim_win_close, win, false)
        end
      end
    end
    -- Clear search highlights
    vim.cmd("nohlsearch")
  end)
  return "<esc>"
end, { expr = true })

-- Smart Splits
-- moving
-- Alt (not Ctrl), so Ctrl-l keeps clearing search highlights and multicursors.
-- Zellij leaves Alt-hjkl alone; moving between Zellij panes is Ctrl-g then hjkl.
vim.keymap.set("n", "<A-h>", require("smart-splits").move_cursor_left)
vim.keymap.set("n", "<A-j>", require("smart-splits").move_cursor_down)
vim.keymap.set("n", "<A-k>", require("smart-splits").move_cursor_up)
vim.keymap.set("n", "<A-l>", require("smart-splits").move_cursor_right)
-- resize
vim.keymap.set("n", "<C-S-h>", require("smart-splits").resize_left)
vim.keymap.set("n", "<C-S-j>", require("smart-splits").resize_down)
vim.keymap.set("n", "<C-S-k>", require("smart-splits").resize_up)
vim.keymap.set("n", "<C-S-l>", require("smart-splits").resize_right)
-- swapping buffers
vim.keymap.set("n", "<leader>sh", require("smart-splits").swap_buf_left)
vim.keymap.set("n", "<leader>sj", require("smart-splits").swap_buf_down)
vim.keymap.set("n", "<leader>sk", require("smart-splits").swap_buf_up)
vim.keymap.set("n", "<leader>sl", require("smart-splits").swap_buf_right)
