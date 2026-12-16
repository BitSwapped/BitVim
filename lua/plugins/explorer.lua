return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		---@type snacks.Config
		opts = {
			bigfile = { enabled = true },
			explorer = { enabled = false },
			input = { enabled = true },
			notifier = {
				enabled = true,
				timeout = 3000,
			},
			quickfile = { enabled = true },
			scroll = { enabled = true },
			words = { enabled = true },
		},
		keys = {
			-- Other
			{
				"<leader>z",
				function()
					Snacks.zen()
				end,
				desc = "Toggle Zen Mode",
			},
			{
				"<leader>Z",
				function()
					Snacks.zen.zoom()
				end,
				desc = "Toggle Zoom",
			},
			{
				"<leader>n",
				function()
					Snacks.notifier.show_history()
				end,
				desc = "Notification History",
			},
			{
				"<leader>bd",
				function()
					Snacks.bufdelete()
				end,
				desc = "Delete Buffer",
			},
			{
				"<leader>un",
				function()
					Snacks.notifier.hide()
				end,
				desc = "Dismiss All Notifications",
			},
			{
				"<c-/>",
				function()
					Snacks.terminal()
				end,
				desc = "Toggle Terminal",
			},
			{
				"<c-_>",
				function()
					Snacks.terminal()
				end,
				desc = "which_key_ignore",
			},
			{
				"]]",
				function()
					Snacks.words.jump(vim.v.count1)
				end,
				desc = "Next Reference",
				mode = { "n", "t" },
			},
			{
				"[[",
				function()
					Snacks.words.jump(-vim.v.count1)
				end,
				desc = "Prev Reference",
				mode = { "n", "t" },
			},
		},
	},

	-- File explorer.
	{
		"echasnovski/mini.files",
		version = "*",
		keys = {
			{
				"<leader>e",
				function()
					require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
				end,
				desc = "Open mini.files (current dir)",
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
						vim.g.startup_dir_explorer = true
						vim.schedule(function()
							require("mini.files").open(dir, true)
						end)
					end
				end,
			})
		end,
		opts = {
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
			require("mini.files").setup(opts)

			local show_dotfiles = true
			local toggle_dotfiles = function()
				show_dotfiles = not show_dotfiles
				require("mini.files").refresh({
					content = {
						filter = show_dotfiles and function()
							return true
						end or function(e)
							return not vim.startswith(e.name, ".")
						end,
					},
				})
			end

			local map = function(buf, lhs, rhs, desc)
				vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
			end

			vim.api.nvim_create_autocmd("User", {
				pattern = "MiniFilesBufferCreate",
				callback = function(args)
					local buf = args.data.buf_id
					map(buf, "g.", toggle_dotfiles, "Toggle hidden files")
					map(buf, "gc", function()
						local entry = require("mini.files").get_fs_entry()
						if entry then
							vim.fn.chdir(vim.fs.dirname(entry.path))
						end
					end, "Set cwd to current dir")

					for _, split in ipairs({ { "s", "horizontal" }, { "v", "vertical" } }) do
						map(buf, "<C-w>" .. split[1], function()
							vim.cmd("belowright " .. split[2] .. " split")
							require("mini.files").set_target_window(vim.api.nvim_get_current_win())
							require("mini.files").go_in({ close_on_file = false })
						end, "Open in " .. split[2] .. " split")
					end
				end,
			})

			vim.api.nvim_create_autocmd("User", {
				pattern = "MiniFilesExplorerClose",
				callback = function()
					if not vim.g.startup_dir_explorer then
						return
					end
					vim.g.startup_dir_explorer = nil

					vim.schedule(function()
						local buf = vim.api.nvim_get_current_buf()
						local empty = vim.api.nvim_buf_get_name(buf) == ""
							and not vim.bo[buf].modified
							and vim.api.nvim_buf_line_count(buf) == 1
							and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
						if not empty then
							return
						end

						if #vim.api.nvim_list_wins() > 1 then
							vim.cmd("close")
						else
							vim.cmd("qall")
						end
					end)
				end,
			})
		end,
	},
}
