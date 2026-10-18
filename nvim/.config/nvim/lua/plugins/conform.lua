return {
	"stevearc/conform.nvim",
	opts = {
		default_format_opts = {
			lsp_format = "fallback",
		},

		formatters = {
			injected = {
				ignore_errors = false,
			},
		},

		formatters_by_ft = {
			lua = { "stylua" },
			nix = { "alejandra" },
			tex = { "latexindent" },
			python = { "ruff_format" },
			javascript = { "prettierd" },
			typescript = { "prettierd" },
			svelte = { "prettierd" },
      rust = { "rustfmt", lsp_format = "fallback" },
		},
	},
}
