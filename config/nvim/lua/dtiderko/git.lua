vim.pack.add({
	"https://github.com/NeogitOrg/neogit",
	"https://github.com/nvim-mini/mini.diff",
})
require("mini.diff").setup({ view = { style = "sign" } })
vim.keymap.set("n", "<leader>G", vim.cmd.Neogit)
