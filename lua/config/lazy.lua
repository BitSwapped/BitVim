-- Bit Vim - Plugin Manager --

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Bootstrap lazy.nvim if it is not installed.
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"

	local result = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		lazyrepo,
		lazypath,
	})

	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ result, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})

		vim.fn.getchar()
		os.exit(1)
	end
end

-- Add lazy.nvim to the runtime path.
vim.opt.rtp:prepend(lazypath)

-- Configure lazy.nvim.
require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},

	defaults = {
		lazy = false,
		version = false,
	},
	performance = {
		rtp = { -- Disable unnecessary nvim features to speed up startup.
			disabled_plugins = {
				"gzip",
				"zip",
				"zipPlugin",
				"tar",
				"tarPlugin",
				"getscript",
				"getscriptPlugin",
				"vimball",
				"vimballPlugin",
				"2html_plugin",
				"logiPat",
				"rrhelper",
				"spellfile_plugin",
				"matchit",
				"netrw",
				"netrwPlugin",
				"netrwSettings",
				"netrwFileHandlers",
				"tutor",
			},
		},
	},
	install = {
		colorscheme = { "varium", "catppuccin" },
	},

	checker = {
		enabled = false,
	},

	change_detection = {
		enabled = true,
		notify = false,
	},

	ui = {
		border = "rounded",
	},
})
