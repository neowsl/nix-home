return {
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
}
