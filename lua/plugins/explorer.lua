-- Shared hidden-file state, used by opts and the toggle.
local show_hidden = true
local hidden_filter = function(entry)
	return show_hidden or not vim.startswith(entry.name, ".")
end

return {
	"echasnovski/mini.files",
	version = "*",
	lazy = false,
	keys = {
		{
			"<leader>e",
			function()
				local path = vim.api.nvim_buf_get_name(0)
				if path == "" then
					path = vim.uv.cwd()
				end
				require("mini.files").open(path, true)
			end,
			desc = "Open mini.files (current file)",
		},
		{
			"<leader>E",
			function()
				require("mini.files").open(vim.uv.cwd(), true)
			end,
			desc = "Open mini.files (cwd)",
		},
	},
	init = function()
		vim.api.nvim_create_autocmd("UIEnter", {
			once = true,
			callback = function()
				local dir = vim.fn.argv(0)
				if dir ~= "" and vim.fn.isdirectory(dir) == 1 then
					vim.schedule(function()
						require("mini.files").open(dir, true)
					end)
				end
			end,
		})
	end,
	opts = {
		content = { filter = hidden_filter },
		windows = { preview = true, width_focus = 30, width_preview = 30 },
		mappings = {
			close = "q",
			go_in_plus = "l",
			go_out = "h",
			go_out_plus = "H",
			reset = "<BS>",
			show_help = "g?",
			synchronize = "=",
			trim_left = "<",
			trim_right = ">",
		},
		options = { use_as_default_explorer = false },
	},
	config = function(_, opts)
		local mf = require("mini.files")
		mf.setup(opts)

		vim.api.nvim_create_autocmd("User", {
			pattern = "MiniFilesBufferCreate",
			callback = function(args)
				local buf = args.data.buf_id
				local map = function(lhs, rhs, desc)
					vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
				end

				map("g.", function()
					show_hidden = not show_hidden
					mf.refresh({ content = { filter = hidden_filter } })
				end, "Toggle hidden files")

				map("gc", function()
					local entry = mf.get_fs_entry()
					if entry then
						vim.fn.chdir(vim.fs.dirname(entry.path))
					end
				end, "Set cwd to current dir")

				-- Split from the window you came from, then open the entry there.
				local split = function(cmd, desc, lhs)
					map(lhs, function()
						local target = mf.get_target_window()
						if not target then
							return
						end
						local new_win
						vim.api.nvim_win_call(target, function()
							vim.cmd(cmd)
							new_win = vim.api.nvim_get_current_win()
						end)
						mf.set_target_window(new_win)
						mf.go_in({ close_on_file = false })
					end, desc)
				end

				split("belowright split", "Open in horizontal split", "<C-w>s")
				split("belowright vsplit", "Open in vertical split", "<C-w>v")
			end,
		})
	end,
}
