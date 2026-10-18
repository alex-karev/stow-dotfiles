return {
	"nvim-telescope/telescope.nvim",
	event = "VimEnter",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"jvgrootveld/telescope-zoxide",
	},

	config = function()
		require("telescope").setup({
			defaults = {
				mappings = {
					i = {
						["<Tab>"] = "move_selection_next",
						["<S-Tab>"] = "move_selection_previous",
						["<esc>"] = "close",
					},
				},
			},

			pickers = {
				find_files = {
					layout_config = {
						prompt_position = "top",
					},
					sorting_strategy = "ascending",
					find_command = {
						"rg",
						"--files",
						"--hidden",
						"--glob",
						-- "!**/.git/*",
						"!.git",
					},
				},
			},
		})
	end,
}
