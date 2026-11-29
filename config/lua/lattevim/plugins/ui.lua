return {
	{
		"mini.icons",
		beforeAll = function()
			---@diagnostic disable-next-line: duplicate-set-field
			package.preload["nvim-web-devicons"] = function()
				require("mini.icons").mock_nvim_web_devicons()
				return package.loaded["nvim-web-devicons"]
			end
		end,
		after = function()
			require("mini.icons").setup({})
		end,
	},
	{
		"bufferline.nvim",
		event = "DeferredUIEnter",
		keys = {
			{ "<leader>bp", "<Cmd>BufferLineTogglePin<CR>", desc = "Toggle pin" },
			{ "<leader>bP", "<Cmd>BufferLineGroupClose ungrouped<CR>", desc = "Delete non-pinned" },
			{ "<leader>br", "<Cmd>BufferLineCloseRight<CR>", desc = "Delete buffers to the right" },
			{ "<leader>bl", "<Cmd>BufferLineCloseLeft<CR>", desc = "Delete buffers to the left" },

			{ "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev buffer" },
			{ "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
			{ "[b", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev buffer" },
			{ "]b", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },

			{ "<leader>bL", "<cmd>BufferLineMovePrev<cr>", desc = "Move buffer left" },
			{ "<leader>bR", "<cmd>BufferLineMoveNext<cr>", desc = "Move buffer right" },
			{ "[B", "<cmd>BufferLineMovePrev<cr>", desc = "Move buffer left" },
			{ "]B", "<cmd>BufferLineMoveNext<cr>", desc = "Move buffer right" },

			{ "<leader>bb", "<cmd>BufferLinePick<cr>", desc = "Pick buffer" },
		},
		after = function()
			local showtabline = vim.opt.showtabline

			require("bufferline").setup({
				options = {
					close_command = function(n)
						Snacks.bufdelete(n)
					end,
					---@diagnostic disable-next-line: assign-type-mismatch
					right_mouse_command = false,
					middle_mouse_command = "bdelete! %d",
					show_buffer_close_icons = false,
					diagnostics = "nvim_lsp",
					-- diagnostics_indicator = function(_, _, diag)
					-- 	local icons = { error = "\u{f057} ", warning = "\u{f071} " }
					-- 	local out = {}
					-- 	for kind, icon in pairs(icons) do
					-- 		if diag[kind] then
					-- 			out[#out + 1] = icon .. diag[kind]
					-- 		end
					-- 	end
					-- 	return table.concat(out, " ")
					-- end,
					always_show_bufferline = true,
					offsets = { { filetype = "snacks_layout_box" } },
					highlights = require("catppuccin.special.bufferline").get_theme({}),
				},
			})

			vim.opt.showtabline = showtabline
		end,
	},
	{
		"lualine.nvim",
		event = "DeferredUIEnter",
		after = function()
			local function lsp_names()
				local names = vim.tbl_map(function(c)
					return c.name
				end, vim.lsp.get_clients({ bufnr = 0 }))
				return #names > 0 and (" " .. table.concat(names, ",")) or ""
			end

			local function cond_file()
				return not vim.tbl_contains({
					"snacks_picker_input",
					"snacks_picker_list",
					"snacks_terminal",
				}, vim.bo.filetype)
			end

			require("lualine").setup({
				options = {
					globalstatus = true,
					component_separators = "",
					section_separators = { left = "", right = "" },
					disabled_filetypes = { statusline = { "snacks_dashboard" } },
				},
				sections = {
					lualine_a = { "mode" },
					lualine_b = { "branch" },
					lualine_c = {
						{
							"filetype",
							cond = cond_file,
							icon_only = true,
							separator = "",
							padding = { left = 1, right = 0 },
						},
						{
							"filename",
							cond = cond_file,
							path = 1,
							symbols = { modified = "●", readonly = "" },
						},
					},
					lualine_x = {
						lsp_names,
					},
					lualine_y = {
						{
							"diagnostics",
							symbols = {
								error = " ",
								warn = " ",
								info = "󰌵 ",
								hint = " ",
							},
						},

						{
							"diff",
							source = function()
								local d = vim.b.gitsigns_status_dict
								if d then
									return { added = d.added, modified = d.changed, removed = d.removed }
								end
							end,
						},
					},
					lualine_z = { "location" },
				},
			})
		end,
	},
	{
		"which-key.nvim",
		event = "DeferredUIEnter",
		after = function()
			require("which-key").setup({
				preset = "helix",
				spec = {
					{ "<leader>b", group = "buffer" },
					{ "<leader>c", group = "code" },
					{ "<leader>f", group = "file/find" },
					{ "<leader>g", group = "git" },
					{ "<leader>gh", group = "hunks" },
					{ "<leader>s", group = "search" },
					{ "<leader>u", group = "ui" },
					{ "<leader>q", group = "quit/session" },
					{ "<leader>w", group = "windows" },
					{ "[", group = "prev" },
					{ "]", group = "next" },
					{ "g", group = "goto" },
					{ "z", group = "fold" },
					-- better descriptions
					{ "gx", desc = "Open with system app" },
					{ "K", desc = "Hover" },
				},
				icons = {
					rules = {
						{ pattern = "find", icon = "", color = "green" },
						{ pattern = "search", icon = "", color = "green" },
						{ pattern = "recent", icon = "" },
						{ pattern = "error", icon = "", color = "red" },
						{ pattern = "warning", icon = "", color = "yellow" },
						{ pattern = "grep", icon = "󰈞", color = "green" },
						{ pattern = "command history", icon = "", color = "azure" },
					},
				},
			})
		end,
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Keymaps",
			},
		},
	},
}
