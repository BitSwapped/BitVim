return {
  -- Icons
  {
    "echasnovski/mini.icons",
    lazy = false,
    opts = {},
    init = function()
      package.preload["nvim-web-devicons"] = function()
        require("mini.icons").mock_nvim_web_devicons()
        return package.loaded["nvim-web-devicons"]
      end
    end,
  },

  -- Indentation Guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      indent = {
        char = "│",
        tab_char = "│",
        highlight = "Whitespace",
      },
      scope = {
        enabled = false,
      },
      exclude = {
        filetypes = {
          "Trouble",
          "trouble",
          "alpha",
          "dashboard",
          "help",
          "lazy",
          "mason",
          "neo-tree",
          "notify",
          "snacks_dashboard",
          "snacks_notif",
          "snacks_terminal",
          "snacks_win",
          "toggleterm",
          "fzf",
          "fzf-lua",
          "minifiles",
          "TelescopePrompt",
        },
      },
      whitespace = {
        remove_blankline_trail = true,
      },
    },
  },

  -- Active Indentation Scope
  {
    "echasnovski/mini.indentscope",
    event = { "BufReadPost", "BufNewFile" },
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        desc = "Disable indentation scope in special buffers",
        pattern = {
          "alpha",
          "dashboard",
          "help",
          "lazy",
          "mason",
          "fzf",
          "fzf-lua",
          "minifiles",
          "neo-tree",
          "notify",
          "startify",
          "snacks_dashboard",
          "snacks_notif",
          "snacks_terminal",
          "snacks_win",
          "toggleterm",
          "TelescopePrompt",
        },
        callback = function(event)
          vim.b[event.buf].miniindentscope_disable = true
        end,
      })
    end,
    opts = {
      symbol = "│",
      options = {
        try_as_border = true,
      },
    },
  },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    event = { "BufReadPost", "BufNewFile" },

    -- Prevent statusline flicker during startup.
    init = function()
      vim.g.lualine_laststatus = vim.o.laststatus

      if vim.fn.argc(-1) > 0 then
        -- Reserve statusline space until Lualine loads.
        vim.o.statusline = " "
      else
        -- Hide the statusline on the starter page.
        vim.o.laststatus = 0
      end
    end,

    opts = function()
      -- Optimize Lualine's internal require calls.
      local lualine_require = require("lualine_require")
      lualine_require.require = require

      -- Restore the user's original statusline setting.
      vim.o.laststatus = vim.g.lualine_laststatus

      return {
        options = {
          theme = "auto",
          globalstatus = vim.o.laststatus == 3,
          icons_enabled = true,

          -- Flat, restrained separators.
          component_separators = {
            left = "│",
            right = "│",
          },

          section_separators = {
            left = "",
            right = "",
          },

          -- Disable statusline rendering in special buffers.
          disabled_filetypes = {
            statusline = {
              "dashboard",
              "alpha",
              "ministarter",
              "lazy",
            },
          },
        },

        sections = {
          -- Left side.
          lualine_a = {
            {
              "mode",
              fmt = function(str)
                return str:upper()
              end,
            },
          },

          lualine_b = {
            {
              "branch",
              icon = "",
            },
            "diff",
            {
              "diagnostics",
              sources = { "nvim_diagnostic" },
              sections = {
                "error",
                "warn",
                "info",
                "hint",
              },
              symbols = {
                error = " ",
                warn = " ",
                info = " ",
                hint = "󰌵 ",
              },
              update_in_insert = false,
            },
          },

          lualine_c = {
            {
              "filename",
              path = 1,
              symbols = {
                modified = " ●",
                readonly = " ",
                unnamed = "[No Name]",
              },
            },
          },

          -- Right side.
          lualine_x = {
            "filetype",
          },

          lualine_y = {
            "progress",
          },

          lualine_z = {
            "location",
          },
        },

        inactive_sections = {
          lualine_a = {},
          lualine_b = {},

          lualine_c = {
            {
              "filename",
              path = 1,
            },
          },

          lualine_x = {
            "location",
          },

          lualine_y = {},
          lualine_z = {},
        },

        extensions = {
          "lazy",
          "quickfix",
        },
      }
    end,
  },

  -- Bufferline
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = {
      "echasnovski/mini.icons",
    },
    keys = {
      { "<leader>bp", "<cmd>BufferLineTogglePin<cr>",            desc = "Pin Buffer" },
      { "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<cr>", desc = "Close Non-Pinned" },
      { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>",          desc = "Close Other Buffers" },
      { "<leader>br", "<cmd>BufferLineCloseRight<cr>",           desc = "Close Buffers Right" },
      { "<leader>bl", "<cmd>BufferLineCloseLeft<cr>",            desc = "Close Buffers Left" },
      { "<S-h>",      "<cmd>BufferLineCyclePrev<cr>",            desc = "Previous Buffer" },
      { "<S-l>",      "<cmd>BufferLineCycleNext<cr>",            desc = "Next Buffer" },
    },
    opts = {
      options = {
        mode = "buffers",

        -- Minimal separators and active-buffer underline
        separator_style = "thick",

        always_show_bufferline = true,
        show_buffer_close_icons = false,
        show_close_icon = false,
        show_tab_indicators = false,

        diagnostics = "nvim_lsp",
        diagnostics_update_in_insert = false,

        get_element_icon = function(element)
          local icon, hl = require("mini.icons").get("filetype", element.filetype)
          return icon, hl
        end,

        modified = {
          button = "●",
        },

        max_name_length = 18,
        max_prefix_length = 13,
        truncate_names = true,

        offsets = {
          {
            filetype = "neo-tree",
            text = "File Explorer",
            text_align = "left",
            separator = true,
          },
          {
            filetype = "minifiles",
            text = "File Explorer",
            text_align = "left",
            separator = true,
          },
        },

        hover = {
          enabled = true,
          delay = 200,
          reveal = { "close" },
        },
      },
    },
  },

  -- Command Line, Messages and LSP UI
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    opts = {
      cmdline = {
        enabled = true,
        view = "cmdline_popup",
        format = {
          cmdline = {
            pattern = "^:",
            icon = "",
            lang = "vim",
          },
          search_down = {
            kind = "search",
            pattern = "^/",
            icon = " ",
            lang = "regex",
          },
          search_up = {
            kind = "search",
            pattern = "^%?",
            icon = " ",
            lang = "regex",
          },
          filter = {
            pattern = "^:%s*!",
            icon = "$",
            lang = "bash",
          },
          lua = {
            pattern = {
              "^:%s*lua%s+",
              "^:%s*lua%s*=%s*",
              "^:%s*=%s*",
            },
            icon = "",
            lang = "lua",
          },
          help = {
            pattern = "^:%s*he?l?p?%s+",
            icon = "󰋖",
          },
        },
      },

      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
        },
        hover = {
          enabled = true,
          view = "hover",
        },
        signature = {
          enabled = true,
        },
      },

      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
      },

      routes = {
        {
          filter = {
            event = "msg_show",
            any = {
              { find = "%d+L, %d+B" },
              { find = "; after #%d+" },
              { find = "; before #%d+" },
            },
          },
          view = "mini",
        },
      },
    },
  },
}
