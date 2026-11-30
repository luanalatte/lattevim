return {
	servers = {
		phpantom_lsp = {},
		-- phpactor = {},
	},
	formatters_by_ft = {
		php = { lsp_format = "last" }, -- phpantom_lsp runs various php and blade formatters, but we want keep-sorted first.
		blade = { lsp_format = "last" },
		-- php = { "pint", "php_cs_fixer", stop_after_first = true },
		-- blade = { "blade-formatter" },
	},
	linters_by_ft = {
		-- php = { "phpstan" }, -- phpantom_lsp runs phpstan
	},
}
