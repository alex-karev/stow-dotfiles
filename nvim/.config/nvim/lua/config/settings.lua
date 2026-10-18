-- Disable deprecation warnings
vim.deprecate = function() end

-- Make comments brighter and italic
vim.api.nvim_set_hl(0, "Comment", {
	--fg = "#YOUR_COLOR",
	italic = true,
})

vim.api.nvim_set_hl(0, "@comment", {
	--fg = "#YOUR_COLOR",
	italic = true,
})

vim.api.nvim_set_hl(0, "TSComment", {
	--fg = "#YOUR_COLOR",
	italic = true,
})

vim.api.nvim_set_hl(0, "@lsp.type.interface", {
	link = "@lsp.type.enum",
})
