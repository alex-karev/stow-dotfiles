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
        "ruff",
        "json-lsp",
        "css-lsp",
        "cmake-language-server",
        "svelte-language-server",
        "clangd",
        "html-lsp",
        "rust-analyzer",
        "texlab",
        "vtsls",
        "lua-language-server"
			},
			auto_update = false,
			run_on_start = true,
		})
	end,
}
