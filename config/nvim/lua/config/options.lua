-- set leader key
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- show number
vim.o.number = true

-- remove extra space at the bottom
vim.opt.cmdheight = 0

-- hide the ~ symbol
vim.opt.fillchars = { eob = " " }

-- enable mouse mode, can be used for resizing split for example
vim.opt.mouse = "a"

-- sync clipboard between os and neovim
vim.schedule(function()
	vim.opt.clipboard = "unnamedplus"
end)

vim.opt.splitright = true
vim.opt.splitbelow = true

-- use termguicolors
vim.opt.termguicolors = true

-- keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- how many spaces per tab
vim.o.tabstop = 4

-- how many spaces per shift
vim.o.shiftwidth = 4

-- highlight line where cursor is
vim.o.cursorline = true

-- copy indentation from current line when creating new line
vim.o.autoindent = true

-- Enable persistent undo (uses Neovim's default state/undo dir and creates it automatically)
vim.opt.undofile = true

-- Enable Treesitter-based code folding
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99 -- Start with all folds open

-- Soft-wrap long lines visually without inserting hard line breaks in code
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.list = false
