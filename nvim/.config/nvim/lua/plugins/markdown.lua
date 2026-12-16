return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-mini/mini.nvim" }, -- if you use the mini.nvim suite
	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {
		only_render_image_at_cursor = true,
		heading = {
			backgrounds = {
				"RenderMarkdownH2Bg",
				"RenderMarkdownH2Bg",
				"RenderMarkdownH3Bg",
				"RenderMarkdownH4Bg",
				"RenderMarkdownH5Bg",
				"RenderMarkdownH6Bg",
			},
		},
		latex = {
			enabled = true,
			render_modes = true,
			-- converter = { "utftex" },
		},
		link = {
			image_custom = false,
		},
	},
}
