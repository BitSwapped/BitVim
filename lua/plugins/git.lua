return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "▎" },
				change = { text = "▎" },
				delete = { text = "▁" },
				topdelete = { text = "▔" },
				changedelete = { text = "▎" },
				untracked = { text = "▎" },
			},
		},
		keys = {
			-- Navigation
			{
				"]h",
				function()
					require("gitsigns").next_hunk()
				end,
				desc = "Next hunk",
			},
			{
				"[h",
				function()
					require("gitsigns").prev_hunk()
				end,
				desc = "Prev hunk",
			},

			-- Hunk actions (normal)
			{
				"<leader>ghs",
				function()
					require("gitsigns").stage_hunk()
				end,
				desc = "Stage hunk",
			},
			{
				"<leader>ghr",
				function()
					require("gitsigns").reset_hunk()
				end,
				desc = "Reset hunk",
			},
			{
				"<leader>ghu",
				function()
					require("gitsigns").undo_stage_hunk()
				end,
				desc = "Undo stage hunk",
			},
			{
				"<leader>ghp",
				function()
					require("gitsigns").preview_hunk()
				end,
				desc = "Preview hunk",
			},

			-- Hunk actions (visual selection)
			{
				"<leader>ghs",
				function()
					require("gitsigns").stage_hunk({ vim.fn.line("v"), vim.fn.line(".") })
				end,
				mode = "v",
				desc = "Stage selected lines",
			},
			{
				"<leader>ghr",
				function()
					require("gitsigns").reset_hunk({ vim.fn.line("v"), vim.fn.line(".") })
				end,
				mode = "v",
				desc = "Reset selected lines",
			},

			-- Buffer actions
			{
				"<leader>ghS",
				function()
					require("gitsigns").stage_buffer()
				end,
				desc = "Stage buffer",
			},
			{
				"<leader>ghR",
				function()
					require("gitsigns").reset_buffer()
				end,
				desc = "Reset buffer",
			},

			-- Diff and blame
			{
				"<leader>ghd",
				function()
					require("gitsigns").diffthis()
				end,
				desc = "Diff this",
			},
			{
				"<leader>ghD",
				function()
					require("gitsigns").diffthis("~")
				end,
				desc = "Diff against previous",
			},
			{
				"<leader>ghb",
				function()
					require("gitsigns").blame_line({ full = true })
				end,
				desc = "Blame line",
			},

			-- Toggles
			{
				"<leader>gtb",
				function()
					require("gitsigns").toggle_current_line_blame()
				end,
				desc = "Toggle line blame",
			},
			{
				"<leader>gtd",
				function()
					require("gitsigns").toggle_deleted()
				end,
				desc = "Toggle deleted lines",
			},
		},
	},
}
