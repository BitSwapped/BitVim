return {
	{
		"ibhagwan/fzf-lua",

		cmd = "FzfLua",

		dependencies = {
			"echasnovski/mini.icons",
		},

		keys = {
			{
				"<leader>ff",
				function()
					require("fzf-lua").files()
				end,
				desc = "Find files",
			},
			{
				"<leader>fg",
				function()
					require("fzf-lua").live_grep()
				end,
				desc = "Live grep",
			},
			{
				"<leader>fb",
				function()
					require("fzf-lua").buffers()
				end,
				desc = "Find buffers",
			},
			{
				"<leader>fr",
				function()
					require("fzf-lua").oldfiles()
				end,
				desc = "Recent files",
			},
			{
				"<leader>fh",
				function()
					require("fzf-lua").help_tags()
				end,
				desc = "Help tags",
			},
			{
				"<leader>fd",
				function()
					require("fzf-lua").diagnostics_workspace()
				end,
				desc = "Workspace diagnostics",
			},
		},

		opts = {
			-- Fuzzy finder colors.
			fzf_colors = {
				true,
			},

			-- Floating window.
			winopts = {
				height = 0.85,
				width = 0.85,
				row = 0.5,
				col = 0.5,
				border = "rounded",

				-- File preview.
				preview = {
					layout = "flex",
					flip_columns = 120,
					horizontal = "right:50%",
					vertical = "down:45%",
					scrollbar = "border",
				},
			},
		},
	},
}
