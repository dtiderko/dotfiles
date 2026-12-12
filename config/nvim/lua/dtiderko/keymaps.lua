vim.g.mapleader = " "

local map = vim.keymap.set

-- terminal
map("n", "<leader>t", vim.cmd.term)
map("t", "<esc>", [[<C-\><C-n>]])

-- buffers
map("n", "<leader>bp", vim.cmd.bp)
map("n", "<leader>bn", vim.cmd.bn)

-- pane switching
map("n", "<leader>h", [[<C-w><C-h>]])
map("n", "<leader>j", [[<C-w><C-j>]])
map("n", "<leader>k", [[<C-w><C-k>]])
map("n", "<leader>l", [[<C-w><C-l>]])

-- pane existence
map("n", "<leader>s", vim.cmd.split)
map("n", "<leader>v", vim.cmd.vsplit)
map("n", "<leader>q", vim.cmd.q)
