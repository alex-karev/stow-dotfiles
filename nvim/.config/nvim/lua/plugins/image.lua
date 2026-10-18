return {
	"3rd/image.nvim",
	build = false, -- so that it doesn't build the rock https://github.com/3rd/image.nvim/issues/91#issuecomment-2453430239
	opts = {
		processor = "magick_cli",
		backend = "sixel",
		integrations = {
			markdown = {
        clear_in_insert_mode = true,
				only_render_image_at_cursor = true,
				resolve_image_path = function(document_path, image_path, fallback)
					local file_dir = vim.fn.expand("%:p:h")
					local notes_dir = vim.fn.expand("~/Data/Notes")
					if not image_path:find("^" .. notes_dir) and file_dir:find("^" .. notes_dir) then
						return notes_dir .. "/Attachments/" .. image_path
					end
					return fallback(document_path, image_path)
				end,
			},
		},
	},
}
