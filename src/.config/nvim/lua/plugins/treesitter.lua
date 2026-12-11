return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      local parsers = {
        "bash",
        "c",
        "cpp",
        "css",
        "go",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
      }

      -- Old nvim-treesitter (master)
      local ok, configs = pcall(require, "nvim-treesitter.configs")
      if ok then
        configs.setup({
          ensure_installed = parsers,
          highlight = { enable = true, additional_vim_regex_highlighting = false },
          indent = { enable = true },
        })
        return
      end

      -- New nvim-treesitter rewrite (main)
      local ok_new, ts = pcall(require, "nvim-treesitter")
      if ok_new and type(ts.setup) == "function" then
        ts.setup({})
      end
    end,
  },
  {
    "windwp/nvim-ts-autotag",
    event = "VeryLazy",
    opts = {
      opts = {
        enable_close = true,
        enable_rename = true,
        enable_close_on_slash = false,
      },
    },
  },
}
