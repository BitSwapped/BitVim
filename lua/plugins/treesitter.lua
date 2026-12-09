return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",

		opts = {
			install_dir = vim.fn.stdpath("data") .. "/site",
		},

		config = function(_, opts)
			require("nvim-treesitter").setup(opts)

			-- Enable Treesitter highlighting.
			vim.api.nvim_create_autocmd("FileType", {
				pattern = {
					"c",
					"lua",
					"bash",
					"make",
					"markdown",
					"markdown_inline",
					"json",
					"yaml",
					"toml",
					"python",
					"vim",
					"vimdoc",
				},
				callback = function(event)
					pcall(vim.treesitter.start, event.buf)
				end,
			})
		end,
	},
}
