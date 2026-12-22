return {
	-- markdown preview
	{
		"lukas-reineke/headlines.nvim",
		dependencies = "nvim-treesitter/nvim-treesitter",
		opts = {},
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			local npairs = require "nvim-autopairs"
			npairs.setup {}

			local Rule = require "nvim-autopairs.rule"

			npairs.add_rule(Rule("$", "$", "typst"))
		end,
	},
	"HiPhish/rainbow-delimiters.nvim",
	{
		"folke/todo-comments.nvim",
		opts = {},
	},
	-- hlsearch functionality
	"romainl/vim-cool",
}
