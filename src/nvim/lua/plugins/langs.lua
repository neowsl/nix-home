-- language-specific plugins
return {
	{
		"chomosuke/typst-preview.nvim",
		ft = "typst",
		opts = {
			dependencies_bin = {
				["tinymist"] = "tinymist",
				["websocat"] = "websocat",
			},
		},
		keys = {
			{
				"<LocalLeader>p",
				"<cmd>TypstPreviewToggle<CR>",
				desc = "Preview Typst file",
			},
		},
	},
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {},
	},
	-- {
	-- 	"mrcjkb/haskell-tools.nvim",
	-- 	version = "^6",
	-- 	ft = "haskell",
	-- },
	{
		"mrcjkb/rustaceanvim",
		lazy = false,
	},
	{
		"nvim-flutter/flutter-tools.nvim",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = true,
	},
}
