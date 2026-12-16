return {
	"nvim-mini/mini.nvim",
	version = "*",
	lazy = false,
	priority = 1000,
	-- Load the generated colorscheme and follow updates in every Neovim instance.
	config = function()
		vim.o.termguicolors = true
		local path = vim.fn.stdpath("config") .. "/colors/tinty.lua"
		local last_content
		local group = vim.api.nvim_create_augroup("TintyTheme", { clear = true })

		-- Compare file contents so focus events do not reapply unchanged colors.
		local function reload()
			local file = io.open(path, "r")
			if not file then
				return
			end
			local content = file:read("*a")
			file:close()
			if content == last_content then
				return
			end

			local ok, err = pcall(vim.cmd.colorscheme, "tinty")
			if ok then
				last_content = content
			else
				vim.notify("Tinty: " .. tostring(err), vim.log.levels.ERROR)
			end
		end

		reload()
		vim.api.nvim_create_autocmd("FocusGained", { group = group, callback = reload })

		-- Polling also detects file creation and atomic replacement through symlinks.
		local watcher = assert(vim.uv.new_fs_poll())
		local ok, err = watcher:start(path, 1000, vim.schedule_wrap(function(poll_error)
			if not poll_error and vim.v.exiting == vim.NIL then
				reload()
			end
		end))
		if not ok then
			watcher:close()
			vim.notify("Tinty: could not watch palette: " .. tostring(err), vim.log.levels.ERROR)
			return
		end

		-- Release the watcher before Neovim exits.
		vim.api.nvim_create_autocmd("VimLeavePre", {
			group = group,
			once = true,
			callback = function()
				watcher:stop()
				watcher:close()
			end,
		})
	end,
}
