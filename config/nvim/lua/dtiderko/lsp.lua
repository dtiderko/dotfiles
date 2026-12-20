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
	"rnix-lsp",
	"ruff",
	"rust_analyzer",
	"stylua",
	"ts_ls",
	"ty",
	"zls",
}

require("mason").setup()
require("mason-tool-installer").setup({
	ensure_installed = lsp_servers,
	auto_update = true,
})
require("mason-lspconfig").setup({
	ensure_installed = lsp_servers,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		local bufmap = function(mode, lhs, rhs)
			vim.keymap.set(mode, lhs, rhs, { buffer = args.buf })
		end

		if client and client:supports_method("textDocument/foldingRange") then
			local win = vim.api.nvim_get_current_win()
			vim.wo[win].foldexpr = "v:lua.vim.lsp.foldexpr()"
		end

		-- help
		bufmap("n", "K", vim.lsp.buf.hover)
		bufmap("n", "gd", vim.lsp.buf.definition)
		bufmap("n", "gD", vim.lsp.buf.declaration)
		bufmap("n", "gi", vim.lsp.buf.implementation)
		bufmap("n", "go", vim.lsp.buf.type_definition)
		bufmap("n", "gr", vim.lsp.buf.references)
		bufmap("n", "gs", vim.lsp.buf.signature_help)

		-- actions
		bufmap("n", "<leader>rn", vim.lsp.buf.rename)
		bufmap("n", "<leader>a", vim.lsp.buf.code_action)

		-- errors
		bufmap("n", "gl", vim.diagnostic.open_float)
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
