return {
	"HakonHarnes/img-clip.nvim",
	event = "VeryLazy",
	opts = {
		default = {
			dir_path = function()
				local file_dir = vim.fn.expand("%:p:h")
				local notes_dir = vim.fn.expand("~/Data/Notes")
				if file_dir:find("^" .. notes_dir) then
					return notes_dir .. "/Attachments"
				end
				return "assets"
			end,
		},
	},
	keys = {
		{ "<leader>p", "<cmd>PasteImage<cr>", desc = "Paste image from system clipboard" },
	},
}
