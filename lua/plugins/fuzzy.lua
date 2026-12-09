return {
  {
    "MagicDuck/grug-far.nvim",
    cmd = { "GrugFar", "GrugFarWithin" },
    keys = {
      {
        "<leader>sr",
        function()
          require("grug-far").open()
        end,
        desc = "Search and replace",
      },
      {
        "<leader>sw",
        function()
          require("grug-far").open({
            prefills = { search = vim.fn.expand("<cword>") },
          })
        end,
        desc = "Search and replace word under cursor",
      },
      {
        "<leader>sr",
        function()
          require("grug-far").with_visual_selection()
        end,
        mode = "x",
        desc = "Search and replace selection",
      },
    },
    opts = {
      transient = false,
    },
  },
  {
    "ibhagwan/fzf-lua",

    cmd = "FzfLua",

    dependencies = {
      "echasnovski/mini.icons",
    },

    keys = {
      {
        "<leader>ff",
        function()
          require("fzf-lua").files()
        end,
        desc = "Find files",
      },
      {
        "<leader>fg",
        function()
          require("fzf-lua").live_grep()
        end,
        desc = "Live grep",
      },
      {
        "<leader>fb",
        function()
          require("fzf-lua").buffers()
        end,
        desc = "Find buffers",
      },
      {
        "<leader>fr",
        function()
          require("fzf-lua").oldfiles()
        end,
        desc = "Recent files",
      },
      {
        "<leader>fh",
        function()
          require("fzf-lua").help_tags()
        end,
        desc = "Help tags",
      },
      {
        "<leader>fd",
        function()
          require("fzf-lua").diagnostics_workspace()
        end,
        desc = "Workspace diagnostics",
      },
    },

    opts = {
      -- Fuzzy finder colors.
      fzf_colors = {
        true,
      },

      -- Floating window.
      winopts = {
        height = 0.85,
        width = 0.85,
        row = 0.5,
        col = 0.5,
        border = "rounded",

        -- File preview.
        preview = {
          layout = "flex",
          flip_columns = 120,
          horizontal = "right:50%",
          vertical = "down:45%",
          scrollbar = "border",
        },
      },
    },
  },
}
