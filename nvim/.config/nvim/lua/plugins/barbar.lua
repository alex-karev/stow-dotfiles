return {
	"romgrk/barbar.nvim",
	dependencies = {
		"lewis6991/gitsigns.nvim",
		"nvim-tree/nvim-web-devicons",
	},

	opts = {
		animation = false,

		exclude_ft = {
			"lspinfo",
			"qf",
			"help",
		},

		icons = {
			separator_at_end = false,
		},
	},
}
