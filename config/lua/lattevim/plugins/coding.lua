return {
	{ "SchemaStore.nvim" }, -- used by LSPs for json and yaml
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
	{
		"blink.cmp",
		event = { "InsertEnter", "CmdlineEnter" },
		before = function()
			-- ensure mini.pairs has set up its <CR> mapping before blink captures the fallback
			require("lz.n").trigger_load("mini.pairs")
		end,
		after = function()
			require("blink.cmp").setup({
				keymap = {
					preset = "enter",
					["<CR>"] = {
						"accept",
						function()
							local ok, mp = pcall(require, "mini.pairs")
							if not ok then
								return false
							end
							vim.api.nvim_feedkeys(mp.cr(), "n", false)
							return true
						end,
						"fallback",
					},
				},
				completion = {
					accept = { auto_brackets = { enabled = true } },
					menu = { draw = { treesitter = { "lsp" } } },
					documentation = { auto_show = true, auto_show_delay_ms = 200 },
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
			})
		end,
	},
	{
		"mini.pairs",
		event = { "InsertEnter", "CmdlineEnter" },
		after = function()
			local opts = {
				modes = { insert = true, command = true, terminal = false },
				skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
				skip_ts = { "string" },
				skip_unbalanced = true,
				markdown = true,
				-- mappings = {
				-- 	["<"] = { action = "open", pair = "<>", neigh_pattern = "^[^\\]", register = { cr = false } },
				-- 	[">"] = { action = "close", pair = "<>", neigh_pattern = "^[^\\]", register = { cr = false } },
				-- },
			}

			local pairs = require("mini.pairs")
			pairs.setup(opts)

			-- custom skip logic taken from LazyVim
			local open = pairs.open
			---@diagnostic disable-next-line: duplicate-set-field
			pairs.open = function(pair, neigh_pattern)
				if vim.fn.getcmdline() ~= "" then
					return open(pair, neigh_pattern)
				end
				local o, c = pair:sub(1, 1), pair:sub(2, 2)
				local line = vim.api.nvim_get_current_line()
				local cursor = vim.api.nvim_win_get_cursor(0)
				local next = line:sub(cursor[2] + 1, cursor[2] + 1)
				local before = line:sub(1, cursor[2])
				if opts.markdown and o == "`" and vim.bo.filetype == "markdown" and before:match("^%s*``") then
					return "`\n```" .. vim.api.nvim_replace_termcodes("<up>", true, true, true)
				end
				if opts.skip_next and next ~= "" and next:match(opts.skip_next) then
					return o
				end
				if opts.skip_ts and #opts.skip_ts > 0 then
					local ok, captures =
						pcall(vim.treesitter.get_captures_at_pos, 0, cursor[1] - 1, math.max(cursor[2] - 1, 0))
					for _, capture in ipairs(ok and captures or {}) do
						if vim.tbl_contains(opts.skip_ts, capture.capture) then
							return o
						end
					end
				end
				if opts.skip_unbalanced and next == c and c ~= o then
					local _, count_open = line:gsub(vim.pesc(pair:sub(1, 1)), "")
					local _, count_close = line:gsub(vim.pesc(pair:sub(2, 2)), "")
					if count_close > count_open then
						return o
					end
				end
				return open(pair, neigh_pattern)
			end
		end,
	},
	{
		"ts-autotag.nvim",
		lazy = false,
		after = function()
			require("ts-autotag").setup({
				auto_rename = { enabled = true },
				filetypes = {
					-- keep-sorted start
					"blade",
					"html",
					"javascript",
					"javascriptreact",
					"php",
					"templ",
					"typescript",
					"typescriptreact",
					"xml",
					-- keep-sorted end
				},
			})
		end,
	},
	{
		"conform.nvim",
		event = "BufWritePre",
		cmd = "ConformInfo",
		after = function()
			local langs = require("lattevim.langs")

			require("conform").setup({
				default_format_opts = {
					timeout_ms = 500,
					async = true,
					lsp_format = "fallback",
				},
				formatters = {
					["pint"] = {
						prepend_args = { "--parallel" },
					},
				},
				formatters_by_ft = vim.tbl_deep_extend(
					"force",
					langs.formatters_by_ft(),
					{ ["*"] = { "keep-sorted" } }
				),
				format_on_save = function(buf)
					if not require("lattevim.config.format").enabled(buf) then
						return
					end

					return { timeout_ms = 3000 }
				end,
			})
		end,
		keys = {
			{
				"<leader>cf",
				function()
					require("conform").format()
				end,
				desc = "Format",
			},
		},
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
}
