local M = {}

local dir = vim.fn.stdpath("state") .. "/sessions/"
vim.fn.mkdir(dir, "p")

vim.o.sessionoptions = "buffers,curdir,tabpages,winsize,help,globals,skiprtp,folds"

local active = true

function M.is_active()
	return active
end

function M.set_active(state)
	active = state
end

-- one session per working directory
local function path_for(cwd)
	return dir .. (cwd:gsub("[\\/:]+", "%%")) .. ".vim"
end

local function has_real_buffers()
	for _, b in ipairs(vim.api.nvim_list_bufs()) do
		if
			vim.api.nvim_buf_is_loaded(b)
			and vim.bo[b].buftype == ""
			and vim.api.nvim_buf_get_name(b) ~= ""
			and not vim.tbl_contains({ "gitcommit", "gitrebase" }, vim.bo[b].filetype)
		then
			return true
		end
	end
	return false
end

function M.save()
	if not active or not has_real_buffers() then
		return
	end
	-- special windows (picker, explorer, ...) restore as empty splits, so close them first
	for _, w in ipairs(vim.api.nvim_list_wins()) do
		local b = vim.api.nvim_win_get_buf(w)
		if vim.bo[b].buftype ~= "" and vim.bo[b].filetype ~= "help" then
			pcall(vim.api.nvim_win_close, w, true)
		end
	end
	vim.cmd("mksession! " .. vim.fn.fnameescape(path_for(vim.fn.getcwd())))
end

local function source(file)
	if file and vim.uv.fs_stat(file) then
		vim.cmd("silent! source " .. vim.fn.fnameescape(file))
		return true
	end
	vim.notify("No session found", vim.log.levels.INFO)
end

function M.restore()
	source(path_for(vim.fn.getcwd()))
end

function M.restore_last()
	local newest, mtime = nil, 0
	for _, f in ipairs(vim.fn.glob(dir .. "*.vim", false, true)) do
		local stat = vim.uv.fs_stat(f)
		if stat and stat.mtime.sec > mtime then
			newest, mtime = f, stat.mtime.sec
		end
	end
	source(newest)
end

function M.toggle()
	active = not active
	vim.notify("Session autosave " .. (active and "enabled" or "disabled"))
end

vim.api.nvim_create_autocmd("VimLeavePre", {
	group = vim.api.nvim_create_augroup("lattevim.session", { clear = true }),
	callback = M.save,
})

vim.keymap.set("n", "<leader>qs", M.restore, { desc = "Restore session (cwd)" })
vim.keymap.set("n", "<leader>ql", M.restore_last, { desc = "Restore last session" })
-- vim.keymap.set("n", "<leader>qd", M.toggle, { desc = "Toggle session autosave" })

return M
