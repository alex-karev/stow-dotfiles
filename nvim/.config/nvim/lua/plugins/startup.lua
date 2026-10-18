return {
	"goolord/alpha-nvim",
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")
		local gaps = 3
		dashboard.section.header.val = [[
     _   _  _____ _____  _   _ ________  ___
    | \ | ||  ___|  _  || | | |_   _|  \/  |
    |  \| || |__ | | | || | | | | | | .  . |
    | . ` ||  __|| | | || | | | | | | |\/| |
    | |\  || |___\ \_/ /\ \_/ /_| |_| |  | |
    \_| \_/\____/ \___/  \___/ \___/\_|  |_/
    ]]
		dashboard.section.header.opts.hl = "Type"
		dashboard.section.buttons.val = {
			dashboard.button("f", "File Browser", ":Telescope find_files<CR>"),
			dashboard.button("n", "New File", ":ene<CR>"),
			dashboard.button("a", "AI Chat", ":CodeCompanionChat Toggle<CR>:wincmd o<CR>"),
			dashboard.button("r", "Recent Files", ":Telescope oldfiles<CR>"),
			dashboard.button("q", "Quit Neovim", ":qa<CR>"),
		}
		dashboard.section.footer.val = "alex-karev/nixvim"
		dashboard.section.footer.opts.hl = "Keyword"
		dashboard.config.layout = {
			{ type = "padding", val = gaps },
			dashboard.section.header,
			{ type = "padding", val = gaps },
			dashboard.section.buttons,
			{ type = "padding", val = gaps },
			dashboard.section.footer,
		}
		dashboard.opts.opts.noautocmd = true
		alpha.setup(dashboard.config)
	end,
}
