return {
	{
		"BitSwapped/varium.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
		config = function(_, opts)
			require("varium").setup(opts)
			vim.cmd.colorscheme("varium")
		end,
	},
}
