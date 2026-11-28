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
vim.opt.spelllang = { "en", "es" }

-- indentation
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.tabstop = 2
vim.opt.expandtab = true
vim.opt.list = true -- show some invisible characters (like tabs)

-- yank/paste to/from system clipboard
vim.opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"

-- undo history
vim.opt.undofile = true
vim.opt.undolevels = 10000
vim.opt.updatetime = 200

-- folds: treesitter, all open by default
vim.opt.fillchars = {
	foldopen = "",
	foldclose = "",
	fold = " ",
	foldsep = " ",
}
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldtext = ""

-- status and cmdline
vim.opt.cmdheight = 0
vim.opt.laststatus = 3
