return {
	servers = {
		lua_ls = {
			settings = {
				Lua = {
					runtime = { version = "LuaJIT" },
					workspace = { checkThirdParty = false },
					hint = {
						arrayIndex = "Disable",
					},
					telemetry = { enable = false },
				},
			},
		},
	},
	formatters_by_ft = {
		lua = { "stylua" },
	},
}
