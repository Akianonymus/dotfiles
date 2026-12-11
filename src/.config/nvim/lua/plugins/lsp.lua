return {
  {
    "neovim/nvim-lspconfig",
    event = "VeryLazy",
    dependencies = {
      { "folke/neoconf.nvim", cmd = "Neoconf", opts = {} },
      "mason-org/mason.nvim",
    },
    config = function()
      require("configs.lspconfig")
    end,
  },
  {
    "mason-org/mason.nvim",
    dependencies = { "mason-org/mason-lspconfig.nvim" },
    cmd = "Mason",
    opts = {},
  },
  {
    "nvimdev/lspsaga.nvim",
    cmd = "Lspsaga",
    dependencies = { "neovim/nvim-lspconfig" },
    config = require("configs.lspsaga"),
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      auto_close = true,
      focus = true,
    },
  },
  {
    "antosha417/nvim-lsp-file-operations",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      -- require("lsp-file-operations").setup()
    end,
  },

  -- language specific lsp plugins
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  -- Note: nvim-vtsls is no longer needed with vim.lsp.config
  -- vtsls configuration is now handled directly in configs/lspconfig/servers.lua
  -- { "yioneko/nvim-vtsls" },
}
