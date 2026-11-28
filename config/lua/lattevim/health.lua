local M = { loaded = false }

function M.check()
	vim.health.start("lattevim report")

	if M.loaded then
		vim.health.ok("lattevim loaded correctly")
	else
		vim.health.error("lattevim did not load correctly")
	end
end

return M
