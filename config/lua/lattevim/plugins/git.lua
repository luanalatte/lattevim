return {
	{
		"gitsigns.nvim",
		event = { "BufReadPost", "BufNewFile", "BufWritePre" },
		after = function()
			require("gitsigns").setup({
				signs = {
					add = { text = "▎" },
					change = { text = "▎" },
					delete = { text = "" },
					topdelete = { text = "" },
					changedelete = { text = "▎" },
					untracked = { text = "▎" },
				},
				signs_staged = {
					add = { text = "▎" },
					change = { text = "▎" },
					delete = { text = "" },
					topdelete = { text = "" },
					changedelete = { text = "▎" },
				},
				on_attach = function(buf)
					local gs = require("gitsigns")
					local function map(lhs, rhs, desc, mode)
						vim.keymap.set(mode or "n", lhs, rhs, { buffer = buf, desc = desc })
					end

					-- navigation (falls back to native diff-mode motions)
					map("]h", function()
						if vim.wo.diff then
							vim.cmd.normal({ "]c", bang = true })
						else
							gs.nav_hunk("next")
						end
					end, "Next hunk")

					map("[h", function()
						if vim.wo.diff then
							vim.cmd.normal({ "[c", bang = true })
						else
							gs.nav_hunk("prev")
						end
					end, "Prev hunk")

					map("]H", function()
						gs.nav_hunk("last")
					end, "Last hunk")

					map("[H", function()
						gs.nav_hunk("first")
					end, "First hunk")

					-- actions
					map("<leader>gS", gs.stage_hunk, "Stage hunk", { "n", "x" })
					map("<leader>gR", gs.reset_hunk, "Reset hunk", { "n", "x" })
					map("<leader>gbS", gs.stage_buffer, "Stage buffer")
					map("<leader>gbR", gs.reset_buffer, "Reset buffer")
				end,
			})
		end,
	},
}
