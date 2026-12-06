---@diagnostic disable: assign-type-mismatch

local opt = vim.opt

-- Conceal
opt.conceallevel = 2
opt.concealcursor = "nc"

-- Native completion
opt.autocomplete = false
opt.completeopt = ""
opt.pumborder = "single"
opt.complete = ""

-- Session
opt.shada = "" -- fresh session is great imo

-- File Handling
opt.autoread = true
opt.confirm = false

-- UI stuff
opt.relativenumber = false
opt.number = true
opt.numberwidth = 2
opt.ruler = false
opt.laststatus = 3
opt.showmode = false
opt.equalalways = true
opt.cursorline = true
opt.splitbelow = true
opt.splitright = true
opt.cmdheight = 1
opt.termguicolors = true
opt.hidden = true
opt.signcolumn = "yes:1"
opt.belloff = "all"
opt.splitkeep = "screen"
opt.winborder = "single"
opt.clipboard = "unnamedplus"
opt.cursorlineopt = vim.api.nvim_buf_get_name(0) == "" and "number" or "both"
opt.inccommand = "nosplit"
opt.guicursor:append("c-ci-cr:ver25")

opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevelstart = 99
opt.foldcolumn = "0"

opt.fillchars = { eob = " " }
opt.pumheight = 15
opt.diffopt = {
  "internal",
  "filler",
  "closeoff",
  "vertical",
  "algorithm:histogram",
  "inline:char",
  "linematch:60",
  "indent-heuristic",
  "hiddenoff",
}

-- Scrolling
opt.scrolloff = 5
opt.sidescroll = 1
opt.sidescrolloff = 8

-- Wrapping
opt.wrap = false
opt.linebreak = true
opt.breakindent = true
opt.showbreak = " "

-- Indentation
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Mouse
opt.mouse = "a"
opt.mousemodel = "extend"

-- Perf
opt.updatetime = 300

opt.fdo = "search,tag,insert,undo"
opt.synmaxcol = 200
opt.timeoutlen = 500
opt.undofile = true

-- Misc
opt.shortmess:append("sIcC")
opt.whichwrap:append("<>[]")

opt.virtualedit = "block"

opt.list = true
opt.listchars = {
  tab = "» ",
  trail = "·",
  extends = "→",
  precedes = "←",
  nbsp = "␣",
  -- eol = "↲", -- too noisy
}

-- Disable default providers
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
