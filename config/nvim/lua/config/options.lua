-- Disable netrw in favor of neo-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Set <space> as the leader key
-- See `:help mapleader`
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.have_nerd_font = true

-- Show global status line
vim.opt.laststatus = 3

-- Disable mode because it is already in the status line
vim.opt.showmode = false

-- Hide command prompt when not in use
vim.opt.cmdheight = 0
-- Show pending commands in the statusline
vim.opt.showcmdloc = "statusline"

-- Set highlight on search
vim.opt.hlsearch = true

-- Make line numbers default
vim.opt.number = true
vim.opt.numberwidth = 5

-- Enable mouse mode
vim.opt.mouse = "a"

-- Sync clipboard between OS and Neovim.
-- See `:help 'clipboard'`
vim.opt.clipboard = "unnamedplus"

-- Enable break indent
vim.opt.breakindent = true

-- Case insensitive searching UNLESS /C or capital in search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
vim.opt.timeout = true
vim.opt.timeoutlen = 300

-- Set completeopt to have a better completion experience
vim.opt.completeopt = "menuone,noselect"

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Indentation defaults
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4

-- Preview substitutions (%s/aaa/bbb/g)
vim.opt.inccommand = "split"

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10
-- ...also at the end of the file, instead of the last line sticking to the bottom
vim.opt.scrolloffpad = 1

-- Create state directories if they don't exist
local function ensure_dir(path)
  if vim.fn.isdirectory(path) == 0 then
    vim.fn.mkdir(path, "p")
  end
end
ensure_dir(vim.fn.stdpath("state") .. "/backup")
ensure_dir(vim.fn.stdpath("state") .. "/undo")

-- Enable automatic backups
vim.opt.backup = true
vim.opt.backupdir = vim.fn.stdpath("state") .. "/backup//"

-- Enable persistent undo
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath("state") .. "/undo//"
vim.opt.undolevels = 1000
vim.opt.undoreload = 10000

-- Disable swap files
vim.opt.swapfile = false
