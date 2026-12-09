-- Bit Vim - Autocommands --

local group = vim.api.nvim_create_augroup("BitVimAutocmds", {
	clear = true,
})

-- Restore the last cursor position when reopening a file.
vim.api.nvim_create_autocmd("BufReadPost", {
	group = group,
	desc = "Restore last cursor position",
	callback = function(event)
		local buf = event.buf

		if vim.bo[buf].buftype ~= "" or vim.bo[buf].filetype == "gitcommit" then
			return
		end

		local mark = vim.api.nvim_buf_get_mark(buf, '"')
		local line_count = vim.api.nvim_buf_line_count(buf)

		if mark[1] > 0 and mark[1] <= line_count then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- Briefly highlight yanked text.
vim.api.nvim_create_autocmd("TextYankPost", {
	group = group,
	desc = "Highlight yanked text",
	callback = function()
		vim.hl.hl_op({
			higroup = "IncSearch",
			timeout = 300,
		})
	end,
})

-- Equalize splits when the terminal is resized.
vim.api.nvim_create_autocmd("VimResized", {
	group = group,
	desc = "Resize splits",
	callback = function()
		local current_tab = vim.api.nvim_get_current_tabpage()

		vim.cmd("tabdo wincmd =")
		vim.api.nvim_set_current_tabpage(current_tab)
	end,
})

-- Enable wrapping and spell checking for prose.
vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = { "markdown", "text", "gitcommit" },
	desc = "Configure prose editing",
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.spell = true
	end,
})

-- Make help and utility windows easy to close.
vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = { "help", "man", "qf", "checkhealth" },
	desc = "Configure help and utility windows",
	callback = function(event)
		vim.bo[event.buf].buflisted = false

		vim.keymap.set("n", "q", "<Cmd>close<CR>", {
			buffer = event.buf,
			silent = true,
			desc = "Close window",
		})
	end,
})

-- Simplify terminal windows.
vim.api.nvim_create_autocmd("TermOpen", {
	group = group,
	desc = "Configure terminal window",
	callback = function()
		vim.wo.number = false
		vim.wo.relativenumber = false
		vim.wo.signcolumn = "no"
	end,
})
