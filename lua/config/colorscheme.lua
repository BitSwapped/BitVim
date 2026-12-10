-- Bit Vim - Colorscheme Loader --

local colorscheme = "plumrose"

local ok, err = pcall(vim.cmd.colorscheme, colorscheme)

if not ok then
  vim.notify(("Failed to load colorscheme '%s':\n%s"):format(colorscheme, err), vim.log.levels.ERROR)

  vim.cmd.colorscheme("catppuccin")
end
