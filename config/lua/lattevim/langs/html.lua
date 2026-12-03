return {
	servers = {
		html = {},
		emmet_language_server = {
			filetypes = {
				-- keep-sorted start
				"astro",
				"blade",
				"css",
				"eruby",
				"html",
				"htmlangular",
				"htmldjango",
				"javascriptreact",
				"less",
				"sass",
				"scss",
				"svelte",
				"typescriptreact",
				"vue",
				-- keep-sorted end
			},
		},
	},
	formatters_by_ft = {
		html = { "prettier", "prettierd", stop_after_first = true },
	},
	linters_by_ft = {},
}
