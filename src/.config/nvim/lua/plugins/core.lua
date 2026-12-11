local mappings = require("mappings")
return {
  -- branch is required for lockfile generation: the bootstrap clone uses
  -- --single-branch, so lazy.nvim has no origin/HEAD and lock.update() asserts
  { "folke/lazy.nvim", version = "*", branch = "main" },
  {
    "nmac427/guess-indent.nvim",
    event = "VeryLazy",
    config = function()
      require("guess-indent").setup({})
    end,
  },
  {
    "max397574/better-escape.nvim",
    event = "InsertEnter",
    config = function()
      local maps = { j = { k = "<Esc>" }, J = { K = "<Esc>", k = "<Esc>" } }
      require("better_escape").setup({ mappings = { i = maps, c = maps, t = maps, v = maps, s = maps } })
    end,
  },
  {
    "0xAdk/full_visual_line.nvim",
    keys = "V",
    opts = {},
  },

  { "echasnovski/mini.bufremove", keys = mappings.bufremove },
  {
    "nvim-mini/mini.pairs",
    event = "InsertEnter",
    config = function()
      require("mini.pairs").setup({
        modes = { insert = true, command = false, terminal = false },
      })
    end,
  },
  {
    "nacro90/numb.nvim",
    event = "CmdlineEnter",
    config = function()
      require("numb").setup()
    end,
  },
  {
    "ethanholz/nvim-lastplace",
    event = "VeryLazy",
    config = function()
      require("nvim-lastplace").setup({
        lastplace_open_folds = true,
			-- stylua: ignore
        lastplace_ignore_filetype = { "gitcommit", "gitrebase", "hgcommit", "help", "terminal", "packer", "lspinfo", "TelescopePrompt", "TelescopeResults", "mason", "lazy", "", },
        buftype_exclude = { "nofile", "quickfix", "nofile", "help", "fzf", "terminal" },
      })
    end,
  },
  {
    "andymass/vim-matchup",
    init = function()
      vim.g.matchup_matchparen_offscreen = { method = "popup" }
      require("match-up").setup({
        treesitter = {
          stopline = 500,
        },
      })
    end,
  },
  {
    "gbprod/yanky.nvim",
    keys = mappings.yanky,
    config = function()
      require("yanky").setup({ highlight = { timer = 100 }, system_clipboard = { sync_with_ring = false } })
    end,
  },
}
