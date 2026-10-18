local servers = {
	"nixd",
	"jsonls",
	"cssls",
	"cmake",
	"svelte",
	"clangd",
	"html",
	"rust_analyzer",
	"texlab",
	"vtsls",
	"lua_ls",
  "basedpyright"
}

for _, server in ipairs(servers) do
	vim.lsp.config(server, {})
	vim.lsp.enable(server)
end
