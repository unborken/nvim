vim.loader.enable()

vim.g.netrw_banner = 0

vim.o.termguicolors = true
vim.o.number = true
vim.o.relativenumber = true

-- indentation
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.wrap = false
vim.o.smartindent = true

-- window splitting
vim.o.splitright = true

-- UI
vim.o.scrolloff = 8
vim.o.signcolumn = "yes"
vim.o.cmdheight = 0
vim.o.winborder = "rounded"

-- backup
vim.o.swapfile = false
vim.o.backup = false

-- filetype
vim.g.filetype_v = "verilog"

-- lsp
vim.opt.completeopt = { "menuone", "noselect", "popup" }
vim.opt.complete = { "o" }
vim.opt.autocomplete = true
