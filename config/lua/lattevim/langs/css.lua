return {
	servers = {
		cssls = {
			settings = {
				css = { lint = { unknownAtRules = "ignore" } },
				scss = { lint = { unknownAtRules = "ignore" } },
				less = { lint = { unknownAtRules = "ignore" } },
			},
		},
		tailwindcss = {},
	},
	formatters_by_ft = {
		css = { "prettier", "prettierd", stop_after_first = true },
		scss = { "prettier", "prettierd", stop_after_first = true },
		less = { "prettier", "prettierd", stop_after_first = true },
	},
}
