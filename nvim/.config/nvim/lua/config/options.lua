vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.breakindent = true -- Indent after break
vim.opt.undofile = true -- Undo history
vim.opt.showmode = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.wrap = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true -- New split positions
vim.opt.splitbelow = true
vim.opt.list = true -- Whitespace display
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.inccommand = "split" -- Substitution preview
vim.opt.cursorline = true
vim.opt.scrolloff = 10 -- Screen lines above or below cursor
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.spelllang = "en"
vim.o.foldcolumn = '1' -- '0' is not bad
vim.opt.foldlevelstart = 99
vim.opt.foldlevel = 99
vim.opt.foldenable = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- From previous config
-- vim.opt.confirm = true -- Close confirm
-- vim.opt.laststatus = 3

-- Clipboard integration (after UiEnter)
vim.schedule(function()
	vim.opt.clipboard = "unnamedplus"
end)
