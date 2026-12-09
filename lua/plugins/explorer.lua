return {
  "echasnovski/mini.files",
  version = false,
  lazy = false,
  keys = {
    {
      "<leader>e",
      function()
        local path = vim.api.nvim_buf_get_name(0)
        if path == "" then path = vim.uv.cwd() end
        require("mini.files").open(path, true)
      end,
      desc = "Open mini.files (current file)",
    },
    {
      "<leader>E",
      function() require("mini.files").open(vim.uv.cwd(), true) end,
      desc = "Open mini.files (cwd)",
    },
  },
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
    options = { use_as_default_explorer = true },
  },
  config = function(_, opts)
    require("mini.files").setup(opts)

    vim.api.nvim_create_autocmd("User", {
      pattern = "MiniFilesBufferCreate",
      callback = function(args)
        vim.keymap.set("n", "q", function()
          local state = require('mini.files').get_explorer_state()
          local target = state and state.target_window
          local was_dir_buf = false

          if target and vim.api.nvim_win_is_valid(target) then
            local buf = vim.api.nvim_win_get_buf(target)
            was_dir_buf = vim.fn.isdirectory(vim.api.nvim_buf_get_name(buf)) == 1
          end

          require('mini.files').close()

          -- Only close the window if it was showing the directory buffer
          -- (i.e. you started with `nvim .` / `:edit <dir>`).
          if was_dir_buf and target and vim.api.nvim_win_is_valid(target) then
            if #vim.api.nvim_tabpage_list_wins(0) > 1 then
              vim.api.nvim_win_close(target, false)
            else
              vim.cmd("q") -- last window: exit
            end
          end
        end, { buffer = args.data.buf_id, desc = "Close explorer" })
      end,
    })
  end,
}
