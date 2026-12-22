return {
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = function()
			local harpoon = require "harpoon"
			harpoon:setup {}

			vim.keymap.set("n", "<Leader>jj", function()
				harpoon:list():add()
			end, {
				desc = "Harpoon current file",
			})
			vim.keymap.set("n", "<Leader>jl", function()
				harpoon.ui:toggle_quick_menu(harpoon:list(), {
					border = "rounded",
					title_pos = "center",
					ui_width_ratio = 0.40,
				})
			end, {
				desc = "Open harpoon list",
			})

			for i = 1, 9 do
				vim.keymap.set("n", "<Leader>" .. i, function()
					harpoon:list():select(i)
				end, {
					desc = "Open harpooned file #" .. i,
				})
			end
		end,
	},
}
