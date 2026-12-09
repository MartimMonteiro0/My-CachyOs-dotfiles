vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex, { desc = "Netrw explorer" })

-- Dividir janelas (splits) — evita duplicar a barra do NvimTree por engano
vim.keymap.set("n", "<leader>sv", function()
  if vim.bo.filetype ~= "NvimTree" then vim.cmd("vsplit") end
end, { desc = "Split vertical (ao lado)" })
vim.keymap.set("n", "<leader>sh", function()
  if vim.bo.filetype ~= "NvimTree" then vim.cmd("split") end
end, { desc = "Split horizontal (em baixo)" })

-- Navegar entre janelas / barra lateral
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Janela à esquerda" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Janela abaixo" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Janela acima" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Janela à direita" })

-- Redimensionar janelas com Ctrl + Setas
vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Aumentar altura" })
vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Diminuir altura" })
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Diminuir largura" })
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Aumentar largura" })
