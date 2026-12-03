return {
	servers = {
		jsonls = {
			-- the schemastore catalog is slow to load, so only build it when the server starts
			before_init = function(_, config)
				config.settings.json.schemas = require("schemastore").json.schemas()
			end,
			settings = {
				json = {
					validate = { enable = true },
				},
			},
		},
	},
	formatters_by_ft = {
		json = { "prettier", "prettierd", stop_after_first = true },
		jsonc = { "prettier", "prettierd", stop_after_first = true },
	},
}
