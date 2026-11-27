return {
	{
		"conform.nvim",
		event = "BufWritePre",
		cmd = "ConformInfo",
		keys = {
			{
				"<leader>cf",
				function()
					require("conform").format()
				end,
				desc = "Format",
			},
		},
		after = function()
			local langs = require("lattevim.langs")

			require("conform").setup({
				default_format_opts = {
					timeout_ms = 500,
					async = true,
					lsp_format = "fallback",
				},
				formatters = {
					["keep-sorted"] = {
						command = "keep-sorted",
						stdin = true,
						args = { "-" },
					},
				},
				formatters_by_ft = vim.tbl_deep_extend(
					"force",
					langs.formatters_by_ft(),
					{ ["*"] = { "keep-sorted" } }
				),
				format_on_save = {},
			})
		end,
	},
	{
		"nvim-lint",
		event = { "BufReadPost", "BufWritePost" },
		after = function()
			local lint = require("lint")
			lint.linters_by_ft = require("lattevim.langs").linters_by_ft()

			vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
				group = vim.api.nvim_create_augroup("lattevim.lint", { clear = true }),
				callback = function()
					lint.try_lint()
				end,
			})
		end,
	},
	{
		"blink.cmp",
		event = { "InsertEnter", "CmdlineEnter" },
		after = function()
			---@type blink.cmp.Config
			local opts = {
				keymap = {
					preset = "enter",
				},

				completion = {
					documentation = { auto_show = true, auto_show_delay_ms = 300 },
					ghost_text = { enabled = true },
				},

				sources = {
					default = { "lsp", "path", "snippets", "buffer" },
					per_filetype = {
						lua = { inherit_defaults = true, "lazydev" },
					},
					providers = {
						lazydev = {
							name = "LazyDev",
							module = "lazydev.integrations.blink",
							score_offset = 100, -- show at a higher priority than lsp
						},
					},
				},

				signature = { enabled = true },
			}

			require("blink.cmp").setup(opts)
		end,
	},
	{
		"lazydev.nvim",
		ft = "lua",
		after = function()
			require("lazydev").setup({
				library = {
					{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
					{ path = "snacks.nvim", words = { "Snacks" } },
				},
			})
		end,
	},
}
