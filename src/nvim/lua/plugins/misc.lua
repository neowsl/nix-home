-- miscellanous plugins
return {
	{
		"andweeb/presence.nvim",
		event = "VeryLazy",
		opts = {
			neovim_image_text = "Neovim",
			presence_log_level = "error",
			presence_editing_text = "Editing « %s »",
			presence_file_explorer_text = "Browsing files",
			presence_reading_text = "Reading  « %s »",
			presence_workspace_text = "Working on « %s »",
		},
	},
	{
		"APZelos/blamer.nvim",
		config = function()
			vim.g.blamer_enabled = 1
		end,
	},
	{
		"folke/todo-comments.nvim",
		opts = {},
	},
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"<Leader>?",
				function()
					require("which-key").show { global = false }
				end,
				desc = "Show buffer-local keymaps",
			},
		},
	},
	-- {
	-- 	"glacambre/firenvim",
	-- 	build = ":call firenvim#install(0)",
	-- },
	"HiPhish/rainbow-delimiters.nvim",
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
		},
	},
	{
		"kawre/leetcode.nvim",
		cmd = "Leet",
		build = ":TSUpdate html",
		dependencies = {
			{
				"3rd/image.nvim",
				build = false,
				opts = {},
			},
			"MunifTanjim/nui.nvim",
			"nvim-lua/plenary.nvim",
		},
		opts = {
			lang = "python3",
			storage = {
				home = "~/dev/leetcode/solutions",
			},
			injector = {
				["python3"] = {
					imports = function()
						return {}
					end,
				},
			},
			description = {
				position = "right",
			},
			image_support = true,
		},
	},
	-- markdown preview
	{
		"lukas-reineke/headlines.nvim",
		dependencies = "nvim-treesitter/nvim-treesitter",
		opts = {},
	},
	{
		"mikavilpas/yazi.nvim",
		event = "VeryLazy",
		dependencies = {
			"folke/snacks.nvim",
		},
		opts = {
			open_for_directories = true,
		},
		init = function()
			vim.g.loaded_netrwPlugin = 1
		end,
		keys = {
			{
				"<Leader>n",
				"<cmd>Yazi cwd<CR>",
				desc = "Open Yazi at cwd",
				silent = true,
			},
			{
				"<Leader>N",
				"<cmd>Yazi<CR>",
				desc = "Open Yazi at the current file's directory",
				silent = true,
			},
		},
	},
	{ "nvim-lua/plenary.nvim", lazy = true },
	-- hlsearch functionality
	"romainl/vim-cool",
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
}
