return {
	servers = {
		lua_ls = {
			settings = {
				Lua = {
					hint = {
						arrayIndex = "Disable",
					},
				},
			},
		},
	},
	formatters_by_ft = {
		lua = { "stylua" },
	},
}
