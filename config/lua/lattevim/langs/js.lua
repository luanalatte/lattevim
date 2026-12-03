return {
	servers = {
		ts_ls = {},
	},
	formatters_by_ft = {
		javascript = { "prettier", "prettierd", stop_after_first = true },
		javascriptreact = { "prettier", "prettierd", stop_after_first = true },
		typescript = { "prettier", "prettierd", stop_after_first = true },
	},
	linters_by_ft = {
		javascript = { "eslint_d" },
		javascriptreact = { "eslint_d" },
		typescript = { "eslint_d" },
	},
}
