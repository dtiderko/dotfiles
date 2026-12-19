require("dtiderko.opts")
require("dtiderko.keymaps")

-------------------------------------------------------------------------------
--                                  Plugins                                  --
-------------------------------------------------------------------------------

require("dtiderko.blink")
require("dtiderko.git")
require("dtiderko.lsp")
require("dtiderko.dap")
require("dtiderko.oil")
require("dtiderko.pick")
require("dtiderko.treesitter")

-------------------------------------------------------------------------------
--                                   Theme                                   --
-------------------------------------------------------------------------------

vim.pack.add({ "https://github.com/ellisonleao/gruvbox.nvim" })
vim.cmd.colorscheme("gruvbox")
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

-------------------------------------------------------------------------------
--                                   Style                                   --
-------------------------------------------------------------------------------

vim.pack.add({
	"https://github.com/lukas-reineke/indent-blankline.nvim",
	"https://github.com/nvim-mini/mini.cursorword",
	"https://github.com/nvim-mini/mini.pairs",
	"https://github.com/nvim-mini/mini.hipatterns",
})

require("mini.pairs").setup()
require("mini.cursorword").setup()
require("ibl").setup()
local hipatterns = require("mini.hipatterns")
hipatterns.setup({
	highlighters = {
		-- Highlight standalone 'FIXME', 'HACK', 'TODO', 'NOTE'
		fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
		hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
		todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
		note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },

		-- Highlight hex color strings (`#rrggbb`) using that color
		hex_color = hipatterns.gen_highlighter.hex_color(),
	},
})

-------------------------------------------------------------------------------
--                                 Provider                                  --
-------------------------------------------------------------------------------

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
