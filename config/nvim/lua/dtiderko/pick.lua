vim.pack.add({
	"https://github.com/nvim-mini/mini.icons",
	"https://github.com/nvim-mini/mini.pick",
})

require("mini.icons").setup()
require("mini.pick").setup()

local builtin = require("mini.pick").builtin
vim.keymap.set("n", "<leader><leader>", builtin.files)
vim.keymap.set("n", "<leader>g", builtin.grep_live)
