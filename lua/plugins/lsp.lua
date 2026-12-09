return {
  -- Mason: External tool manager.
  {
    "mason-org/mason.nvim",
    cmd = {
      "Mason",
      "MasonInstall",
      "MasonUninstall",
      "MasonUninstallAll",
      "MasonUpdate",
      "MasonLog",
    },
    opts = {
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },

  -- LSP server integration.
  {
    "mason-org/mason-lspconfig.nvim",

    event = { "BufReadPre", "BufNewFile" },

    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },

    opts = {
      ensure_installed = {
        "lua_ls",
        "clangd",
        "zls",
        "rust_analyzer",
      },

      automatic_enable = true,
    },
  },

  -- External tool installer.
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",

    cmd = {
      "MasonToolsInstall",
      "MasonToolsUpdate",
      "MasonToolsClean",
    },

    dependencies = {
      "mason-org/mason.nvim",
    },

    opts = {
      ensure_installed = {
        "clang-format",
        "stylua",
        "ruff",
        "prettierd",
      },

      auto_update = false,
      run_on_start = false,
    },
  },
}
