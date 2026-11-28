-- true colors
vim.opt.termguicolors = true

-- typing options
vim.opt.timeoutlen = 300

-- line numbers
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.signcolumn = "yes"

-- text
vim.opt.wrap = false
vim.opt.spell = false

-- indentation
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.tabstop = 2
vim.opt.expandtab = true
vim.opt.list = true -- show some invisible characters (like tabs)

-- yank/paste to/from system clipboard
vim.opt.clipboard = "unnamedplus"

-- status and cmdline
vim.opt.cmdheight = 0
vim.opt.laststatus = 3
