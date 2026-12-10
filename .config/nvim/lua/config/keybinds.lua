local tiling = require("config.tiling")

vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex, { desc = "Netrw explorer" })

-- Tiling / Splits (estilo Hyprland)
vim.keymap.set("n", "<leader>ss", function()
  tiling.smart_split()
end, { desc = "Smart split (janela atual)" })
vim.keymap.set("n", "<leader>sv", function()
  if tiling.is_tilable(0) then vim.cmd("vsplit") end
end, { desc = "Split vertical (ao lado)" })
vim.keymap.set("n", "<leader>sh", function()
  if tiling.is_tilable(0) then vim.cmd("split") end
end, { desc = "Split horizontal (em baixo)" })
vim.keymap.set("n", "<leader>sz", tiling.toggle_zoom, { desc = "Zoom / maximizar janela" })
vim.keymap.set("n", "<leader>s=", tiling.equalize, { desc = "Equalizar janelas" })
vim.keymap.set("n", "<leader>sr", tiling.rotate, { desc = "Rodar janelas" })
vim.keymap.set("n", "<leader>sq", tiling.close_win, { desc = "Fechar janela" })

-- Trocar janela com vizinha (swap)
vim.keymap.set("n", "<leader>sH", function() tiling.swap("h") end, { desc = "Trocar com janela à esquerda" })
vim.keymap.set("n", "<leader>sJ", function() tiling.swap("j") end, { desc = "Trocar com janela abaixo" })
vim.keymap.set("n", "<leader>sK", function() tiling.swap("k") end, { desc = "Trocar com janela acima" })
vim.keymap.set("n", "<leader>sL", function() tiling.swap("l") end, { desc = "Trocar com janela à direita" })

-- Navegar entre janelas / barra lateral
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Janela à esquerda" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Janela abaixo" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Janela acima" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Janela à direita" })

-- Redimensionar janelas de forma direcional com Ctrl + Setas
vim.keymap.set("n", "<C-Up>", function() tiling.resize("up") end, { desc = "Redimensionar para cima" })
vim.keymap.set("n", "<C-Down>", function() tiling.resize("down") end, { desc = "Redimensionar para baixo" })
vim.keymap.set("n", "<C-Left>", function() tiling.resize("left") end, { desc = "Redimensionar para a esquerda" })
vim.keymap.set("n", "<C-Right>", function() tiling.resize("right") end, { desc = "Redimensionar para a direita" })
