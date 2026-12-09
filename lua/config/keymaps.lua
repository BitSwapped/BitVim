-- Bit Vim - Keymaps --

local function map(mode, lhs, rhs, opts)
  if type(opts) == "string" then
    opts = { desc = opts }
  end
  vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { silent = true }, opts or {}))
end

-- Move by screen line when no count is given, by real line when one is.
local function line_move(key)
  return function()
    return vim.v.count == 0 and ("g" .. key) or key
  end
end

-- Movement
map({ "n", "x" }, "j", line_move("j"), { expr = true, desc = "Down" })
map({ "n", "x" }, "k", line_move("k"), { expr = true, desc = "Up" })
map({ "n", "x" }, "<Down>", line_move("j"), { expr = true, desc = "Down" })
map({ "n", "x" }, "<Up>", line_move("k"), { expr = true, desc = "Up" })

-- Search: keep direction, open folds, and center the match
map("n", "n", function()
  return (vim.v.searchforward == 1 and "n" or "N") .. "zzzv"
end, { expr = true, desc = "Next match" })
map("n", "N", function()
  return (vim.v.searchforward == 1 and "N" or "n") .. "zzzv"
end, { expr = true, desc = "Previous match" })
map({ "x", "o" }, "n", function()
  return vim.v.searchforward == 1 and "n" or "N"
end, { expr = true, desc = "Next match" })
map({ "x", "o" }, "N", function()
  return vim.v.searchforward == 1 and "N" or "n"
end, { expr = true, desc = "Previous match" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", "Left window")
map("n", "<C-j>", "<C-w>j", "Lower window")
map("n", "<C-k>", "<C-w>k", "Upper window")
map("n", "<C-l>", "<C-w>l", "Right window")

-- Window resize
map("n", "<C-Up>", "<cmd>resize +2<cr>", "Increase height")
map("n", "<C-Down>", "<cmd>resize -2<cr>", "Decrease height")
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", "Decrease width")
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", "Increase width")

-- Split and close
map("n", "<leader>-", "<C-w>s", "Split below")
map("n", "<leader>|", "<C-w>v", "Split right")
map("n", "<leader>wd", "<C-w>c", "Close window")

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<cr>", "Clear highlights")

-- Move lines
map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", "Move line down")
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", "Move line up")
map("i", "<A-j>", "<esc><cmd>move .+1<cr>==gi", "Move line down")
map("i", "<A-k>", "<esc><cmd>move .-2<cr>==gi", "Move line up")
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", "Move selection down")
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", "Move selection up")

-- Clipboard (leader)
map({ "n", "x" }, "<leader>y", '"+y', "Yank to clipboard")
map({ "n", "x" }, "<leader>p", '"+p', "Paste from clipboard")

-- Black-hole deletes: don't overwrite the unnamed register
map({ "n", "x" }, "c", '"_c', "Change (no yank)")
map({ "n", "x" }, "C", '"_C', "Change to end of line (no yank)")
map({ "n", "x" }, "d", '"_d', "Delete (no yank)")
map({ "n", "x" }, "D", '"_D', "Delete to end of line (no yank)")
map({ "n", "x" }, "x", '"_x', "Delete character (no yank)")
map("n", "X", '"_X', "Delete character before cursor (no yank)")


-- Visual paste: replace selection with clipboard, keep the unnamed register
map("x", "p", '"+P', "Paste from clipboard (keep register)")

-- Save and quit
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr>", "Save")
map("n", "<leader>w", "<cmd>w<cr>", "Save")
map("n", "<leader>q", "<cmd>q<cr>", "Quit")

-- Join lines and keep the cursor where it was
map("n", "J", "mzJ`z", "Join lines")

-- Indent selection and keep it selected
map("x", ">", ">gv", "Indent right")
map("x", "<", "<gv", "Indent left")
map("x", "<Tab>", ">gv", "Indent right")
map("x", "<S-Tab>", "<gv", "Indent left")
