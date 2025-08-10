-- Espacio como leader key
vim.g.mapleader = " "

-- Cambiar de buffers
vim.keymap.set("n", "<leader>n", ":bn<cr>")
vim.keymap.set("n", "<leader>p", ":bp<cr>")
vim.keymap.set("n", "<leader>x", ":bd<cr>")

-- Copiar a clipboard
vim.keymap.set({"n", "v"}, "<leader>y", [["+y]])
