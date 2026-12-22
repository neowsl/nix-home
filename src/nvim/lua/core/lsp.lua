-- use native Neovim lsp
-- discover servers at https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md
local servers = {
	"astro",
	"bashls",
	"biome",
	"clangd",
	"cssls",
	"emmet_language_server",
	"gdscript",
	"gopls",
	"hls",
	"html",
	"jdtls",
	"lua_ls",
	"nil_ls",
	"ols",
	"pyrefly",
	"svelte",
	"tailwindcss",
	"tinymist",
	"ts_ls",
	-- "verible",
	"yamlls",
	"zls",
}

vim.lsp.config("hls", {
	settings = {
		haskell = {
			plugin = {
				hlint = { globalOn = false },
			},
		},
	},
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			completion = { callSnippet = "Replace" },
			diagnostics = {
				disable = { "missing-fields" },
			},
			workspace = { checkThirdParty = false },
		},
	},
})

vim.lsp.enable(servers)

vim.diagnostic.config {
	virtual_text = false,
	virtual_lines = {
		only_current_line = true,
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "●",
			[vim.diagnostic.severity.WARN] = "●",
			[vim.diagnostic.severity.INFO] = "●",
			[vim.diagnostic.severity.HINT] = "●",
		},
		linehl = {
			[vim.diagnostic.severity.ERROR] = "ErrorMsg",
		},
		numhl = {
			[vim.diagnostic.severity.WARN] = "WarningMsg",
		},
	},
}
