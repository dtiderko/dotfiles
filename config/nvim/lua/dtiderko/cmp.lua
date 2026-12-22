vim.pack.add({
	"https://github.com/saghen/blink.lib",
	"https://github.com/saghen/blink.cmp",
})
local cmp = require("blink.cmp")
cmp.build():pwait()

-- configure
cmp.setup({
	keymap = {
		preset = "default",
		["<Tab>"] = { "accept", "fallback" },
	},
	completion = {
		list = { selection = { auto_insert = false } },
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 0,
		},
	},
})

-- transparent backgrounds
vim.api.nvim_set_hl(0, "BlinkCmpMenu", { bg = "NONE" })
vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder", { bg = "NONE" })
