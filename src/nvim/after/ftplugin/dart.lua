vim.bo.expandtab = true
vim.bo.shiftwidth = 2
vim.bo.tabstop = 2

vim.keymap.set("n", "<Leader>b", ":FlutterRun<CR>", { buffer = true })
vim.keymap.set("n", "<Leader>e", ":FlutterReload<CR>", { buffer = true })
vim.keymap.set("n", "<Leader>x", ":FlutterQuit<CR>", { buffer = true })
vim.keymap.set("n", "<Leader>o", ":FlutterOutlineToggle<CR>", { buffer = true })
