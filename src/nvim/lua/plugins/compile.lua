return {
	{
		"ej-shafran/compile-mode.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"m00qek/baleia.nvim",
		},
		config = function()
			---@type CompileModeOpts
			vim.g.compile_mode = {
				input_word_completion = true,

				ansi_color = { kind = "render", baleia_options = {} },
				ansi_osc = { kind = "render", handlers = {} },
			}
		end,
	},
}
