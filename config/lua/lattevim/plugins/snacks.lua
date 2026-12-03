return {
	{
		"snacks.nvim",
		lazy = false,
		priority = 900,
		after = function()
			---@type snacks.Config
			local opts = {
				picker = { enabled = true },
				explorer = { enabled = true },
				indent = { enabled = true },
				notifier = { enabled = true },
				statuscolumn = { enabled = true },
				dashboard = {
					enabled = true,
					preset = {
						header = [[
██╗      █████╗ ████████╗████████╗███████╗██╗   ██╗██╗███╗   ███╗
██║     ██╔══██╗╚══██╔══╝╚══██╔══╝██╔════╝██║   ██║██║████╗ ████║
██║     ███████║   ██║      ██║   █████╗  ██║   ██║██║██╔████╔██║
██║     ██╔══██║   ██║      ██║   ██╔══╝  ╚██╗ ██╔╝██║██║╚██╔╝██║
███████╗██║  ██║   ██║      ██║   ███████╗ ╚████╔╝ ██║██║ ╚═╝ ██║
╚══════╝╚═╝  ╚═╝   ╚═╝      ╚═╝   ╚══════╝  ╚═══╝  ╚═╝╚═╝     ╚═╝
          ]],
						keys = {
							{
								icon = "",
								key = "f",
								desc = "Find File",
								action = ":lua Snacks.dashboard.pick('files')",
							},
							{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
							-- {
							-- 	icon = " ",
							-- 	key = "g",
							-- 	desc = "Find Text",
							-- 	action = ":lua Snacks.dashboard.pick('live_grep')",
							-- },
							{
								icon = " ",
								key = "r",
								desc = "Recent Files",
								action = ":lua Snacks.dashboard.pick('oldfiles')",
							},
							{
								icon = " ",
								key = "s",
								desc = "Restore Session",
								action = function()
									require("lattevim.config.sessions").restore()
								end,
							},
							{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
						},
					},
					sections = {
						{ section = "header" },
						{ section = "keys", gap = 1, padding = 1 },
					},
				},
			}

			-- stop bufferline from showing on the dashboard

			-- vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
			-- 	callback = function()
			-- 		if vim.bo.filetype == "snacks_dashboard" then
			-- 			vim.o.showtabline = 0
			-- 		else
			-- 			vim.o.showtabline = 2
			-- 		end
			-- 	end,
			-- })

			vim.api.nvim_create_autocmd("User", {
				pattern = "SnacksDashboardOpened",
				callback = function()
					vim.o.showtabline = 0
				end,
			})

			vim.api.nvim_create_autocmd("User", {
				pattern = "SnacksDashboardClosed",
				callback = function()
					vim.o.showtabline = 2
				end,
			})

			require("snacks").setup(opts)

			local function map(lhs, rhs, desc, mode)
				vim.keymap.set(mode or "n", lhs, rhs, { desc = desc })
			end

			-- Misc
			map("<leader>e", Snacks.explorer.open, "File Explorer")
			map("<leader>:", Snacks.picker.command_history, "Command history")
			map("<leader>n", Snacks.notifier.show_history, "Notification history")
			map("<c-`>", Snacks.terminal.toggle, "Terminal", { "n", "t" })

			-- Find files
			map("<leader><space>", Snacks.picker.files, "Find files")
			map("<leader>/", Snacks.picker.grep, "Grep files")
			map("<leader>ff", Snacks.picker.files, "Find files")
			map("<leader>fg", Snacks.picker.git_files, "Find git files")
			map("<leader>fr", Snacks.picker.recent, "Recent files")

			-- Git
			map("<leader>gg", Snacks.picker.git_status, "Status")
			map("<leader>gd", Snacks.picker.git_diff, "Diff (hunks)")
			map("<leader>gb", Snacks.git.blame_line, "Blame line")
			map("<leader>gB", Snacks.gitbrowse.open, "Browse on remote", { "n", "x" })

			-- Buffers
			map("<leader>bd", Snacks.bufdelete.delete, "Delete Buffer")
			map("<leader>bo", Snacks.bufdelete.other, "Delete other buffers")

			-- Toggles (for which-key)
			Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
			Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
			Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")

			Snacks.toggle
				.new({
					name = "LSP colors",
					get = function()
						return vim.lsp.document_color.is_enabled()
					end,
					set = function(state)
						vim.lsp.document_color.enable(state)
					end,
				})
				:map("<leader>uc")

			local sessions = require("lattevim.config.sessions")

			Snacks.toggle
				.new({
					name = "session autosave",
					get = sessions.is_active,
					set = sessions.set_active,
				})
				:map("<leader>qd")

			local format = require("lattevim.config.format")

			Snacks.toggle
				.new({
					name = "autoformat (global)",
					get = function()
						return vim.g.autoformat ~= false
					end,
					set = function(state)
						vim.g.autoformat = state
					end,
				})
				:map("<leader>uF")

			Snacks.toggle
				.new({
					name = "autoformat (buffer)",
					get = function()
						return format.enabled(0)
					end,
					set = function(state)
						vim.b.autoformat = state
					end,
				})
				:map("<leader>uf")
		end,
	},
}
