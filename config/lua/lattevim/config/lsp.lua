vim.lsp.config("*", {
	root_markers = { ".git" },
})

-- disabled by default, can be toggled via snacks/which-key
vim.lsp.document_color.enable(false)

local severity = vim.diagnostic.severity
vim.diagnostic.config({
	virtual_text = { prefix = "●" },
	severity_sort = true,
	signs = {
		text = {
			[severity.ERROR] = " ",
			[severity.WARN] = "",
			[severity.HINT] = "󰌵 ",
			[severity.INFO] = " ",
		},
	},
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("lattevim.lsp-attach", { clear = true }),
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)

		local function map(lhs, rhs, desc, mode)
			vim.keymap.set(mode or "n", lhs, rhs, { buffer = ev.buf, desc = desc })
		end

		local function picker(name, _opts)
			return function()
				Snacks.picker[name](_opts)
			end
		end

		map("gd", picker("lsp_definitions"), "Goto definition")
		map("gr", picker("lsp_references"), "References")
		map("gI", picker("lsp_implementations"), "Goto implementation")
		map("gy", picker("lsp_type_definitions"), "Goto type definition")
		map("<leader>ss", picker("lsp_symbols"), "LSP symbols")

		map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })
		map("<leader>cr", vim.lsp.buf.rename, "Rename")

		if client and client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
		end
	end,
})

for server, config in pairs(require("lattevim.langs").servers()) do
	vim.lsp.config(server, config)
	vim.lsp.enable(server)
end
