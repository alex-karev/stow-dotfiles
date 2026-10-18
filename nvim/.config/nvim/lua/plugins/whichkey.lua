return {
	"folke/which-key.nvim",
	opts = {
		delay = 100,

		spec = {
			{
				"<leader>f",
				group = "[F]ind/[F]ormat",
			},
			{
				"<leader>c",
				group = "[C]ode",
				mode = { "n", "x" },
			},
			{
				"<leader>d",
				group = "[D]ocument",
			},
			{
				"<leader>l",
				group = "[L]SP",
			},
			{
				"<leader>n",
				group = "[N]ew",
			},
			{
				"<leader>g",
				group = "[G]it",
			},
			{
				"<leader>p",
				group = "[P]roject",
			},
			{
				"<leader>a",
				group = "[A]I",
			},
			{
				"<leader>h",
				group = "Git [H]unk",
				mode = { "n", "v" },
			},
		},
	},
}
