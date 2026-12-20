vim.opt.updatetime = 50
vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true

-- line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- indentation
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.smartindent = true
vim.opt.softtabstop = 4
vim.opt.tabstop = 4

-- line visibility
vim.opt.scrolloff = 8
vim.opt.wrap = false

-- search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.wildmode = "list:longest"

-- appearance
vim.opt.colorcolumn = "80,120"
vim.opt.signcolumn = "yes"
vim.opt.winborder = "rounded"

-- folding
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldmethod = "expr"

-- allow project configs
vim.opt.ex = true
