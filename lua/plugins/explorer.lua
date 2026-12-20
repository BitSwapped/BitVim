return {
  {
    "echasnovski/mini.files",
    version = "*",
    lazy = false,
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
          vim.schedule(function()
            local buf = vim.api.nvim_get_current_buf()
            local path = vim.api.nvim_buf_get_name(buf)
            if path ~= "" and vim.fn.isdirectory(path) == 1 then
              -- Do not leave the startup directory buffer as the last buffer.
              vim.cmd.enew()
            end
          end)
        end,
      })
    end,
  },
}
