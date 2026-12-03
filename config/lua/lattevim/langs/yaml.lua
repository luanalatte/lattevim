return {
	servers = {
		yamlls = {
			-- the schemastore catalog is slow to load, so only build it when the server starts
			before_init = function(_, config)
				config.settings.yaml.schemas =
					vim.tbl_extend("keep", config.settings.yaml.schemas, require("schemastore").yaml.schemas())
			end,
			settings = {
				yaml = {
					validate = { enable = true },
					-- merged with the schemastore catalog in before_init
					schemas = {},
				},
			},
		},
	},
	formatters_by_ft = {
		yaml = { "prettier", "prettierd", stop_after_first = true },
	},
}
