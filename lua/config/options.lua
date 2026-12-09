-- Bit Vim - Options --

local Options = {

  -- Navigation
  number = true,        -- Show absolute line numbers.
  relativenumber = true, -- Show relative line numbers for navigation.
  numberwidth = 2,      -- Set the minimum width of the number column.
  cursorline = true,    -- Highlight the current line.
  scrolloff = 4,        -- Keep four lines visible above and below the cursor.
  sidescrolloff = 8,    -- Keep eight columns visible beside the cursor.
  startofline = false,  -- Preserve the cursor's horizontal position when moving to another line.
  jumpoptions = "view", -- Preserve the view when jumping to another location.

  -- Indentation
  expandtab = true,              -- Convert tabs into spaces.
  tabstop = 2,                   -- Display tab characters as two columns.
  shiftwidth = 2,                -- Use two columns for each indentation level.
  softtabstop = 2,               -- Insert or remove two spaces when pressing Tab or Backspace.
  smartindent = true,            -- Automatically adjust indentation after certain syntax patterns.
  autoindent = true,             -- Copy the previous line's indentation when starting a new line.
  shiftround = true,             -- Round indentation changes to multiples of shiftwidth.
  smarttab = true,               -- Use shiftwidth when Tab is pressed at the beginning of a line.
  backspace = "indent,eol,start", -- Allow Backspace over indentation, line breaks and insertion start.

  -- Wrapping
  wrap = true, -- Visually wrap long lines.
  linebreak = true, -- Wrap lines at convenient word boundaries.
  breakindent = true, -- Indent wrapped portions to match the original line's indentation.
  breakindentopt = "shift:2", -- Add two columns of indentation to wrapped lines.
  showbreak = "↳  ", -- Display this symbol before wrapped portions of a line.

  -- Search
  ignorecase = true,     -- Ignore case in searches by default.
  smartcase = true,      -- Make searches case-sensitive when uppercase letters are used.
  hlsearch = true,       -- Highlight all search matches.
  incsearch = true,      -- Show matches while typing a search pattern.
  inccommand = "nosplit", -- Preview substitutions incrementally in the current window.
  wrapscan = true,       -- Continue searching from the beginning or end of the file.

  -- Command-line completion
  wildmenu = true,               -- Enable command-line completion menus.
  wildmode = "longest:full,full", -- Control how command-line completion expands.
  wildoptions = "pum",           -- Display command-line completion in a popup menu.
  wildignorecase = true,         -- Ignore case when completing file and directory names.

  -- Windows
  splitright = true,    -- Open vertical splits to the right.
  splitbelow = true,    -- Open horizontal splits below.
  splitkeep = "screen", -- Preserve the screen position when creating or closing splits.
  laststatus = 3,       -- Use one global statusline.
  winminwidth = 5,      -- Set the minimum width of a window to five columns.
  equalalways = true,   -- Automatically equalize window dimensions after splitting or closing.
  winborder = "rounded", -- Use rounded borders for floating windows.

  -- Completion
  completeopt = { "menu", "menuone", "noselect" }, -- Configure completion menu behavior.
  pumheight = 10,                                 -- Limit popup menus to ten visible entries.

  -- Editing
  undofile = true,      -- Save undo history between editing sessions.
  swapfile = false,     -- Disable swap file creation.
  hidden = true,        -- Allow modified buffers to remain hidden.
  confirm = true,       -- Ask for confirmation before abandoning unsaved changes.
  virtualedit = "block", -- Allow the cursor beyond text boundaries in Visual Block mode.
  showmatch = true,     -- Briefly highlight matching brackets.
  matchtime = 2,        -- Display matching brackets for two tenths of a second.
  joinspaces = false,   -- Use one space after a sentence when joining lines.
  modeline = false,     -- Disable modelines in files.
  conceallevel = 0,     -- Display concealed text normally.

  -- Appearance
  termguicolors = true, -- Enable 24-bit terminal colors.
  signcolumn = "yes", -- Always display the sign column.
  shortmess = "aWFcCI", -- Reduce selected informational messages.
  showmode = false, -- Hide the mode indicator from the command line.
  showcmd = false, -- Hide partially entered commands.
  ruler = false, -- Hide cursor position information.
  showtabline = 0, -- Never display the tab page line.
  mouse = "a", -- Enable mouse support in all modes.
  fillchars = {
    eob = " ", -- Hide the end-of-buffer markers.
    fold = " ", -- Use spaces for folded-line filling.
    foldopen = "▼", -- Use this symbol for open folds.
    foldclose = "▶", -- Use this symbol for closed folds.
    foldsep = "│", -- Use this symbol between folds.
    diff = "╱", -- Use this character for diff filler lines.
  },

  -- Invisible characters
  list = true, -- Display configured invisible characters.

  -- Performance
  updatetime = 250, -- Wait 250 milliseconds before triggering CursorHold events.
  timeout = true,   -- Enable timeout for mapped key sequences.
  timeoutlen = 400, -- Wait 400 milliseconds for mapped key sequences.
  ttimeoutlen = 10, -- Wait 10 milliseconds for terminal key codes.
  redrawtime = 1500, -- Limit time spent on screen redraws to 1500 milliseconds.

  -- Clipboard
  clipboard = "unnamed", -- Use the unnamed register clipboard operations.

  -- History and persistence
  history = 1000,                            -- Retain up to 1000 command-line history entries.
  shada = "!,'1000,<1000,s100,:1000,/1000,h", -- Configure persistent history and register storage.

  sessionoptions = {
    "buffers",    -- Save open buffers.
    "curdir",     -- Save the current working directory.
    "folds",      -- Save fold information.
    "help",       -- Save help windows.
    "tabpages",   -- Save tab pages.
    "winsize",    -- Save window dimensions.
    "winpos",     -- Save window positions.
    "localoptions", -- Save window-local and buffer-local options.
  },

  -- Diff
  diffopt = {
    "internal",          -- Use Neovim's internal diff algorithm.
    "filler",            -- Insert filler lines to align differences.
    "closeoff",          -- Close diff mode when a window is closed.
    "algorithm:histogram", -- Use the histogram diff algorithm.
    "linematch:60",      -- Match similar lines within changed blocks.
  },

  -- External tools
  grepformat = "%f:%l:%c:%m", -- Parse ripgrep output into file, line, column and message.
  grepprg = "rg --vimgrep",  -- Use ripgrep for the :grep command.
}

-- Apply options
for name, value in pairs(Options) do
  vim.opt[name] = value
end

-- Additional option operations
vim.opt.whichwrap:append("<>[]hl") -- Allow horizontal movement across specified line boundaries.

-- Formatting behaviour
vim.opt.formatoptions:remove({ "t", "r", "o", "a", "q", "2" }) -- Remove selected automatic formatting behaviors.
vim.opt.formatoptions:append({ "c", "n", "j", "l" })           -- Enable selected comment and formatting behaviors.

-- Persistent undo directory
local undo_dir = vim.fn.stdpath("data") .. "/undo" -- Get the persistent undo directory.
vim.fn.mkdir(undo_dir, "p")                        -- Create the directory if it does not exist.
vim.opt.undodir = undo_dir                         -- Set the directory for undo history.
