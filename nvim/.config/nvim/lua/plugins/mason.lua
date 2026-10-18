return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	dependencies = { "mason-org/mason.nvim" },
	config = function()
		require("mason").setup()
		require("mason-tool-installer").setup({
			ensure_installed = {
				"stylua",
        "tree-sitter-cli",
        "basedpyright",
        "ruff"
			},
			auto_update = false,
			run_on_start = true,
		})
	end,
}
