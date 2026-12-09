return {
	"nvim-mini/mini.starter",
	version = false,
	config = function()
		local starter = require("mini.starter")

		starter.setup({
			-- Shown above the items. Use \n for several lines.
			header = table.concat({
				"  ██████╗ ██╗████████╗██╗   ██╗██╗███╗   ███╗",
				"  ██╔══██╗██║╚══██╔══╝██║   ██║██║████╗ ████║",
				"  ██████╔╝██║   ██║   ██║   ██║██║██╔████╔██║",
				"  ██╔══██╗██║   ██║   ╚██╗ ██╔╝██║██║╚██╔╝██║",
				"  ██████╔╝██║   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║",
				"  ╚═════╝ ╚═╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝",
			}, "\n"),

			-- Shown below the items. Set to "" to hide the default usage help.
			footer = "",

			items = {
				-- Your own actions. action can be a command string or a function.
				{ name = "Find file", action = "FzfLua files", section = "Find" },
				{ name = "Live grep", action = "FzfLua live_grep", section = "Find" },
				{ name = "Explorer", action = "lua require('mini.files').open()", section = "Find" },

				-- Pre-built sections from mini.starter.
				starter.sections.recent_files(5, true), -- 5 recent files in the current directory
				starter.sections.builtin_actions(), -- new file, quit, etc.
			},

			content_hooks = {
				starter.gen_hook.adding_bullet("  ░ "),
				starter.gen_hook.aligning("center", "center"),
			},

			autoopen = true, -- open on startup, unless nvim was started with a file or directory
			evaluate_single = false, -- true would run the action when only one item matches a query
		})
	end,
}
