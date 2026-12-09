-- Navegação fluida a partir do modo terminal (como na config do Magicalbat)
vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]], { desc = "Janela à esquerda" })
vim.keymap.set("t", "<C-j>", [[<C-\><C-n><C-w>j]], { desc = "Janela abaixo" })
vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Janela acima" })
vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]], { desc = "Janela à direita" })
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Sair do modo terminal" })

-- Terminal em split horizontal em baixo (estilo Magicalbat / VS Code) — toggle com <leader>t
local term_buf = nil
local term_win = nil

local function toggle_terminal()
  if term_win and vim.api.nvim_win_is_valid(term_win) then
    vim.api.nvim_win_hide(term_win)
    term_win = nil
    return
  end

  vim.cmd("botright 12split")
  term_win = vim.api.nvim_get_current_win()

  if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
    vim.api.nvim_win_set_buf(term_win, term_buf)
  else
    vim.cmd("terminal")
    term_buf = vim.api.nvim_get_current_buf()
    vim.bo[term_buf].buflisted = false
  end

  vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>t", toggle_terminal, { desc = "Abrir/esconder terminal em baixo" })
vim.keymap.set({ "n", "t" }, [[<C-\>]], toggle_terminal, { desc = "Abrir/esconder terminal em baixo" })

-- LazyGit num split do lado direito (<leader>gg) — zero plugins extra
local lg_buf = nil
local lg_win = nil

vim.keymap.set("n", "<leader>gg", function()
  if vim.fn.executable("lazygit") == 0 then
    vim.notify("lazygit não encontrado no PATH", vim.log.levels.ERROR)
    return
  end

  if lg_win and vim.api.nvim_win_is_valid(lg_win) then
    vim.api.nvim_win_close(lg_win, true)
    lg_win = nil
    return
  end

  local width = math.floor(vim.o.columns * 0.45)
  vim.cmd("botright " .. width .. "vsplit")
  lg_win = vim.api.nvim_get_current_win()

  if lg_buf and vim.api.nvim_buf_is_valid(lg_buf) then
    vim.api.nvim_win_set_buf(lg_win, lg_buf)
  else
    lg_buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_win_set_buf(lg_win, lg_buf)
    vim.fn.jobstart("lazygit", {
      term = true,
      on_exit = function()
        if lg_win and vim.api.nvim_win_is_valid(lg_win) then
          vim.api.nvim_win_close(lg_win, true)
        end
        if lg_buf and vim.api.nvim_buf_is_valid(lg_buf) then
          vim.api.nvim_buf_delete(lg_buf, { force = true })
        end
        lg_win = nil
        lg_buf = nil
      end,
    })
  end

  vim.cmd("startinsert")
end, { desc = "Abrir/fechar LazyGit à direita" })
