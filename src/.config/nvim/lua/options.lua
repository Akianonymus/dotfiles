local opt = vim.opt
local g = vim.g

g.mapleader = " "
g.maplocalleader = " "

opt.laststatus = 3
opt.showmode = false

opt.clipboard = "unnamedplus"
opt.cursorline = false

-- Indenting
opt.smarttab = true -- Use shiftwidths at left margin, tabstops everywhere else
opt.expandtab = true
opt.shiftwidth = 2
opt.smartindent = true
opt.shiftround = true -- Always indent/outdent to nearest tabstop
opt.tabstop = 4
opt.softtabstop = 2

opt.fillchars = { eob = " " }
opt.ignorecase = true
opt.smartcase = true
opt.mouse = "a"

-- Numbers
opt.number = true
opt.numberwidth = 2
opt.ruler = false

-- disable nvim intro
opt.shortmess:append("sI")

opt.signcolumn = "yes"
opt.splitbelow = true
opt.splitright = true
opt.termguicolors = true
opt.timeoutlen = 400

-- interval for writing swap file to disk, also used by gitsigns
opt.updatetime = 250

-- go to previous/next line with h,l,left arrow and right arrow
-- when cursor reaches end/beginning of line
opt.whichwrap:append("<>[]hl")

opt.pumheight = 30
opt.undofile = false
opt.swapfile = false

opt.confirm = true
-- borrowed from tjdevries
-- formatoptions: use method calls (chained infix ops unsupported on nvim 0.13+)
opt.formatoptions:remove("a") -- Auto formatting is BAD.
opt.formatoptions:remove("t") -- Don't auto format my code. I got linters for that.
opt.formatoptions:append("c") -- In general, I like it when comments respect textwidth
opt.formatoptions:append("q") -- Allow formatting comments w/ gq
opt.formatoptions:remove("o") -- O and o, don't continue comments
opt.formatoptions:append("r") -- But do continue when pressing enter.
opt.formatoptions:append("n") -- Indent past the formatlistpat, not underneath it.
opt.formatoptions:append("j") -- Auto-remove comments if possible.
opt.formatoptions:remove("2") -- I'm not in gradeschool anymore

opt.sessionoptions = "blank,buffers,curdir,localoptions,folds,help,tabpages,winsize,winpos,terminal"
opt.scrolloff = 2 -- Lines of context
opt.sidescrolloff = 8 -- Columns of context
opt.spelllang = { "en" }
opt.undolevels = 10000
opt.wildmode = "longest:full,full" -- Command-line completion mode
opt.winminwidth = 5 -- Minimum window width
opt.splitkeep = "screen"

-- Disable some in built plugins completely
local disabled_built_ins = {
  "netrw",
  "netrwPlugin",
  "netrwSettings",
  "netrwFileHandlers",
  "gzip",
  "zip",
  "zipPlugin",
  "tar",
  "tarPlugin",
  "getscript",
  "getscriptPlugin",
  "vimball",
  "vimballPlugin",
  "2html_plugin",
  "logipat",
  "rrhelper",
  "spellfile_plugin",
  -- 'matchit',
  --'matchparen',
}
for _, plugin in pairs(disabled_built_ins) do
  vim.g["loaded_" .. plugin] = 1
end
