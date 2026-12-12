vim.g.mapleader = " "

local map = vim.keymap.set

-- terminal
map("n", "<leader>ot", vim.cmd.term)
map("t", "<esc>", [[<C-\><C-n>]])

-- buffers
map("n", "<leader>bp", vim.cmd.bp)
map("n", "<leader>bn", vim.cmd.bn)

-- pane switching
map("n", "<leader>wh", [[<C-w><C-h>]])
map("n", "<leader>wj", [[<C-w><C-j>]])
map("n", "<leader>wk", [[<C-w><C-k>]])
map("n", "<leader>wl", [[<C-w><C-l>]])

-- pane existence
map("n", "<leader>ws", vim.cmd.split)
map("n", "<leader>wv", vim.cmd.vsplit)
map("n", "<leader>wq", vim.cmd.q)
