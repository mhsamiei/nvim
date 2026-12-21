vim.cmd("colorscheme habamax")

local opt = vim.opt

-- =========================
-- General
-- =========================

vim.o.mouse = "a"
vim.o.clipboard = "unnamedplus"

vim.o.encoding = "utf-8"
vim.o.fileencoding = "utf-8"

vim.o.hidden = true
vim.o.confirm = true

-- =========================
-- UI
-- =========================

vim.o.number = true
vim.o.relativenumber = true

vim.o.cursorline = true
vim.o.signcolumn = "yes"

vim.o.termguicolors = true

vim.o.showmode = false
vim.o.laststatus = 3

vim.o.scrolloff = 8
vim.o.sidescrolloff = 8

vim.o.cmdheight = 1

-- =========================
-- Indentation
-- =========================

vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = 4

vim.o.smartindent = true
vim.o.autoindent = true

-- =========================
-- Search
-- =========================

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.incsearch = true
vim.o.hlsearch = true

-- =========================
-- Editing
-- =========================

vim.o.wrap = false
vim.o.linebreak = true

vim.o.backspace = { "indent", "eol", "start" }

vim.o.swapfile = false
vim.o.backup = false
vim.o.writebackup = false

vim.o.undofile = true
vim.o.undolevels = 10000

vim.o.updatetime = 250

-- =========================
-- Completion
-- =========================

opt.completeopt = {
	"menu",
	"menuone",
	"noselect",
}

vim.o.pumheight = 10

-- =========================
-- Splits
-- =========================

vim.o.splitright = true
vim.o.splitbelow = true

-- =========================
-- Folding
-- =========================

vim.o.foldmethod = "syntax"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldenable = true
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99

-- =========================
-- Performance
-- =========================

vim.o.timeout = true
vim.o.timeoutlen = 400

-- =========================
-- Files
-- =========================

vim.o.fileformats = { "unix", "dos" }
vim.o.autoread = true

-- =========================
-- Wildmenu
-- =========================

vim.o.wildmode = { "longest:full", "full" }
vim.o.wildmenu = true

-- =========================
-- List characters
-- =========================

vim.o.list = true
vim.o.listchars = {
	tab = "→ ",
	trail = "·",
	nbsp = "␣",
}
