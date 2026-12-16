-- Disable deprecation warnings
vim.deprecate = function() end

vim.api.nvim_set_hl(0, "@lsp.type.interface", {
	link = "@lsp.type.enum",
})
