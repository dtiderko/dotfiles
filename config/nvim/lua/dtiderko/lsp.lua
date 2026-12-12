vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/stevearc/conform.nvim",
})

local lsp_servers = {
	"bashls",
	"clangd",
	"cmake",
	"cssls",
	"hls",
	"html",
	"jsonls",
	"lua_ls",
	"ruff",
	"rust_analyzer",
	"stylua",
	"ts_ls",
	"ty",
	"zls",
}

require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = lsp_servers,
})

vim.lsp.enable(lsp_servers)
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function()
		local bufmap = function(mode, lhs, rhs)
			vim.keymap.set(mode, lhs, rhs, { buffer = true })
		end

		-- help
		bufmap("n", "K", vim.lsp.buf.hover)
		bufmap("n", "cd", vim.lsp.buf.definition)
		bufmap("n", "cD", vim.lsp.buf.declaration)
		bufmap("n", "ci", vim.lsp.buf.implementation)
		bufmap("n", "ct", vim.lsp.buf.type_definition)
		bufmap("n", "cr", vim.lsp.buf.references)
		bufmap("n", "cs", vim.lsp.buf.signature_help)

		-- actions
		bufmap("n", "<leader>cr", vim.lsp.buf.rename)
		bufmap("n", "<leader>ca", vim.lsp.buf.code_action)

		-- errors
		bufmap("n", "ce", vim.diagnostic.open_float)
	end,
})

-------------------------------------------------------------------------------
--                            Non-LSP Formatters                             --
-------------------------------------------------------------------------------
require("conform").setup({
	formatters_by_ft = {
		python = { "ruff_fix", "ruff_organize_imports", "ruff_format" },
		lua = { "stylua" },
	},

	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback",
	},
})
-------------------------------------------------------------------------------
--                            Special LSP config                             --
-------------------------------------------------------------------------------

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
		},
	},
})
