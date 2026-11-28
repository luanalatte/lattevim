return {
	{
		"catppuccin-nvim",
		lazy = false,
		priority = 1000,
		after = function()
			---@type CatppuccinOptions
			local opts = {
				flavour = "auto",
				background = {
					light = "latte",
					dark = "mocha",
				},
				term_colors = false,
				integrations = {
					-- keep-sorted start
					blink_cmp = true,
					gitsigns = true,
					mini = true,
					-- noice = true,
					snacks = true,
					which_key = true,
					-- keep-sorted end
				},
			}

			require("catppuccin").setup(opts)

			vim.cmd.colorscheme("catppuccin-nvim")
		end,
	},
}
