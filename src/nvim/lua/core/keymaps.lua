vim.keymap.set("n", "<Leader>bq", "<cmd>bdelete<CR>", {
	desc = "Close buffer",
	silent = true,
})

vim.keymap.set("n", "<Leader>y", "<cmd>%y<CR>", {
	desc = "Yank entire buffer",
})

vim.keymap.set("n", "k", "gk", { silent = true })
vim.keymap.set("n", "j", "gj", { silent = true })
