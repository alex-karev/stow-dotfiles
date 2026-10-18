-- Do not copy on delete single characters and rewrite
vim.keymap.set("n", "x", '"_x')
vim.keymap.set("n", "c", '"_c')
vim.keymap.set("n", "C", '"_C')

-- If number + C-d typed, it will change C-d to this number of lines.
-- Fix that by resetting scroll
vim.keymap.set('n', '<C-d>', function()
  vim.wo.scroll = 0
  return '<C-d>zz'
end, { expr = true, desc = "Scroll half page down" })

vim.keymap.set('n', '<C-u>', function()
  vim.wo.scroll = 0
  return '<C-u>zz'
end, { expr = true, desc = "Scroll half page up" })

-- Exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>")

-- Autoformat
vim.keymap.set("n", "<leader>fm", function()
	require("conform").format({
		async = true,
		lsp_fallback = true,
	})
end, { desc = "[F]or[M]at buffer" })

-- Telescope
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "[F]ind [F]iles" })
vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "[F]ind [H]elp" })
vim.keymap.set("n", "<leader>fk", "<cmd>Telescope keymaps<cr>", { desc = "[F]ind [K]eymaps" })
vim.keymap.set("n", "<leader>fs", "<cmd>Telescope builtin<cr>", { desc = "[F]ind [S]ettings" })
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "[F]ind by [G]rep" })
vim.keymap.set("n", "<leader>fd", "<cmd>Telescope diagnostics<cr>", { desc = "[F]ind [D]iagnostics" })
vim.keymap.set("n", "<leader>ft", "<cmd>Telescope buffers<cr>", { desc = "[F]ind [T]abs" })
vim.keymap.set("n", "<leader>fo", "<cmd>Telescope aerial<cr>", { desc = "[F]ind [O]utline" })
vim.keymap.set("n", "<leader><leader>", "<cmd>Telescope current_buffer_fuzzy_find<cr>", {
	desc = "Fuzzy find in current buffer",
})

-- Buffer navigation
vim.keymap.set("n", "<Tab>", "<cmd>BufferNext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-Tab>", "<cmd>BufferPrev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>fb", "<cmd>lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<CR>", { desc = "[F]ile [B]rowser" })

-- Diagnostics
vim.keymap.set("n", "<leader>e", function()
	vim.diagnostic.open_float(nil, {
		focus = false,
		scope = "line",
	})
end, { desc = "Show line diagnostics" })

-- Arrow key reminders
vim.keymap.set({ "i", "n" }, "<left>", '<cmd>echo "Use h to move!! (<C-h> in insert mode)"<CR>')
vim.keymap.set({ "i", "n" }, "<right>", '<cmd>echo "Use l to move!! (<C-l> in insert mode)"<CR>')
vim.keymap.set({ "i", "n" }, "<up>", '<cmd>echo "Use k to move!! (<C-k> in insert mode)"<CR>')
vim.keymap.set({ "i", "n" }, "<down>", '<cmd>echo "Use j to move!! (<C-j> in insert mode)"<CR>')

-- Insert mode movement
vim.keymap.set("i", "<C-h>", "<left>", { desc = "Move left in insert mode" })
vim.keymap.set("i", "<C-l>", "<right>", { desc = "Move right in insert mode" })
vim.keymap.set("i", "<C-k>", "<up>", { desc = "Move up in insert mode" })
vim.keymap.set("i", "<C-j>", "<down>", { desc = "Move down in insert mode" })

-- Window navigation
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Buffer management
vim.keymap.set("n", "<leader>b", "<cmd>enew<CR>", { desc = "Open new buffer" })
vim.keymap.set("n", "<leader>x", "<cmd>BufferClose<CR>", { desc = "Close buffer" })

-- LazyGit
vim.keymap.set("n", "<leader>gl", "<cmd>LazyGit<CR>", { desc = "[L]azy[G]it" })

-- Select again after indent
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })

-- Clear search
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", {
	desc = "Clear search highlight in normal mode",
})

-- LSP actions
vim.keymap.set("n", "<leader>ld", "<cmd>Telescope lsp_definitions<cr>", {
	desc = "[D]efinition",
})
vim.keymap.set("n", "<leader>lr", "<cmd>Telescope lsp_references<cr>", {
	desc = "[R]eferences",
})
vim.keymap.set("n", "<leader>li", "<cmd>Telescope lsp_implementations<cr>", {
	desc = "[I]mplementation",
})
vim.keymap.set("n", "<leader>lt", "<cmd>Telescope lsp_type_definitions<cr>", {
	desc = "[T]ype Definition",
})
vim.keymap.set("n", "<leader>ls", "<cmd>Telescope lsp_document_symbols<cr>", {
	desc = "[S]ymbols",
})
vim.keymap.set("n", "<leader>lw", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", {
	desc = "[W]orkspace Symbols",
})
vim.keymap.set("n", "<leader>ln", vim.lsp.buf.rename, {
	desc = "Re[N]ame",
})
vim.keymap.set({ "n", "x" }, "<leader>la", vim.lsp.buf.code_action, {
	desc = "Code [A]ction",
})
vim.keymap.set("n", "<leader>lD", vim.lsp.buf.declaration, {
	desc = "[D]eclaration",
})

-- AI
vim.keymap.set("n", "<leader>aa", "<cmd>CodeCompanionChat Toggle<cr>", {
	desc = "[A]sk [A]I",
})
vim.keymap.set("n", "<leader>ap", "<cmd>CodeCompanion<cr>", {
	desc = "[A]I [P]rompt",
})
vim.keymap.set("n", "<leader>av", "<cmd>term gemini<cr>", {
	desc = "[A]I [V]ibecode",
})
vim.keymap.set("v", "<leader>ae", "<cmd>CodeCompanion<cr>", {
	desc = "[A]I [E]dit",
})

-- UFO
vim.keymap.set('n', 'zR', require('ufo').openAllFolds)
vim.keymap.set('n', 'zM', require('ufo').closeAllFolds)

-- Code actions
vim.keymap.set("n", "<leader>cs", function()
	vim.o.spell = not vim.o.spell
end, {
	desc = "[C]heck [S]pelling",
})
