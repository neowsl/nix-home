return {
	{
		"neovim/nvim-lspconfig",
	},
	{
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		opts = {
			code_action = {
				keys = { quit = "<Esc>" },
			},
			finder = {
				keys = {
					quit = "<Esc>",
					toggle_or_open = "<CR>",
				},
			},
			lightbulb = { enable = false },
			rename = {
				keys = { quit = "<Esc>" },
			},
		},
		keys = {
			{
				"K",
				":Lspsaga hover_doc<CR>",
				desc = "Hover docs",
				silent = true,
			},
			{
				"<Leader>ca",
				":Lspsaga code_action<CR>",
				desc = "View code actions",
				silent = true,
			},
			{
				"<Leader>cr",
				":Lspsaga rename<CR>",
				desc = "Rename symbol",
				silent = true,
			},
			{
				"<Leader>cf",
				":Lspsaga finder<CR>",
				desc = "Open LSP finder",
				silent = true,
			},
		},
	},
	{
		"ray-x/lsp_signature.nvim",
		opts = {
			bind = true,
			handler_opts = {
				border = "rounded",
			},
		},
	},
	{
		"https://git.sr.ht/~whynothugo/lsp_lines.nvim",
		opts = {},
	},
}
