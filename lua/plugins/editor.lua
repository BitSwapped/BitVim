return {
	-- Word highlighting.
	{
		"echasnovski/mini.cursorword",
		version = false,
		event = { "BufReadPost", "BufNewFile" },

		opts = {},
	},

	-- Commenting.
	{
		"echasnovski/mini.comment",
		version = false,
		event = { "BufReadPost", "BufNewFile" },

		dependencies = {
			"JoosepAlviste/nvim-ts-context-commentstring",
		},

		opts = {
			options = {
				custom_commentstring = function()
					return require("ts_context_commentstring.internal").calculate_commentstring()
						or vim.bo.commentstring
				end,
			},
		},
	},

	-- Automatic pairs.
	{
		"echasnovski/mini.pairs",
		version = false,
		event = "InsertEnter",

		opts = {
			modes = {
				insert = true,
				command = false,
				terminal = false,
			},

			mappings = {
				['"'] = false,
				["'"] = false,
				["`"] = false,
			},
		},
	},

	-- Line-jump preview.
	{
		"nacro90/numb.nvim",
		event = "CmdlineEnter",

		opts = {},
	},

	-- Surround operations.
	{
		"echasnovski/mini.surround",
		version = false,
		event = { "BufReadPost", "BufNewFile" },

		opts = {
			search_method = "cover_or_nearest",
		},
	},

	-- Advanced text objects.
	{
		"echasnovski/mini.ai",
		version = false,
		event = { "BufReadPost", "BufNewFile" },

		opts = function()
			local ai = require("mini.ai")

			return {
				n_lines = 500,

				custom_textobjects = {
					f = ai.gen_spec.treesitter({
						a = "@function.outer",
						i = "@function.inner",
					}),

					c = ai.gen_spec.treesitter({
						a = "@class.outer",
						i = "@class.inner",
					}),

					P = ai.gen_spec.treesitter({
						a = "@parameter.outer",
						i = "@parameter.inner",
					}),
				},
			}
		end,
	},

	-- Enhanced matching and navigation.
	{
		"andymass/vim-matchup",
		event = { "BufReadPost", "BufNewFile" },

		opts = {
			treesitter = {
				stopline = 500,
			},
		},
	},
}
