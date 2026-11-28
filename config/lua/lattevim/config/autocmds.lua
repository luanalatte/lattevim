local function augroup(name)
	return vim.api.nvim_create_augroup("lattevim." .. name, { clear = true })
end

local au = vim.api.nvim_create_autocmd

-- Highlight on yank.
au("TextYankPost", {
	group = augroup("yank"),
	desc = "Highlight yanked text",
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Reload files if they changed externally.
au({ "FocusGained", "TermClose", "TermLeave" }, {
	group = augroup("checktime"),
	callback = function()
		if vim.o.buftype ~= "nofile" then
			vim.cmd("checktime")
		end
	end,
})

-- Close helper windows simply by pressing 'q'.
au("FileType", {
	group = augroup("close_with_q"),
	pattern = { "help", "qf", "man", "checkhealth", "notify", "lspinfo" },
	callback = function(ev)
		vim.bo[ev.buf].buflisted = false
		vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true })
	end,
})

-- Enable wrap and spell for certain buffers.
au("FileType", {
	group = augroup("wrap_spell"),
	pattern = { "text", "markdown", "gitcommit" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.spell = true
	end,
})

-- Autostart treesitter.
au("FileType", {
	group = augroup("treesitter"),
	callback = function(ev)
		if pcall(vim.treesitter.start, ev.buf) then
			vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})
