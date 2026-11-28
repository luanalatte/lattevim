local M = {}

function M.enabled(buf)
	local b = vim.b[buf or 0].autoformat
	if b ~= nil then
		return b
	end
	return vim.g.autoformat ~= false
end

return M
