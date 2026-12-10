-- Navegação fluida a partir do modo terminal (salta entre código, NvimTree e terminais)
vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]], { desc = "Janela à esquerda" })
vim.keymap.set("t", "<C-j>", [[<C-\><C-n><C-w>j]], { desc = "Janela abaixo" })
vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Janela acima" })
vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]], { desc = "Janela à direita" })
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Sair do modo terminal" })

-- Abre um terminal como janela normal em grelha equilibrada (igual ao 's' no NvimTree)
local function open_tiled_terminal()
  -- Se já estiveres num terminal e carregares em Ctrl+\, fecha essa janela
  if vim.bo.buftype == "terminal" then
    vim.cmd("close")
    return
  end

  -- Escolhe a maior janela livre (ignora NvimTree e janelas flutuantes)
  local target = nil
  local max_area = -1
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local ft = vim.bo[vim.api.nvim_win_get_buf(win)].filetype
    if ft ~= "NvimTree" and vim.api.nvim_win_get_config(win).relative == "" then
      local area = vim.api.nvim_win_get_width(win) * vim.api.nvim_win_get_height(win)
      if area >= max_area then
        max_area = area
        target = win
      end
    end
  end

  if target and vim.api.nvim_win_is_valid(target) then
    vim.api.nvim_set_current_win(target)
    local buf = vim.api.nvim_win_get_buf(target)
    local is_empty = vim.api.nvim_buf_get_name(buf) == ""
      and not vim.bo[buf].modified
      and vim.api.nvim_buf_line_count(buf) == 1
      and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""

    if not is_empty then
      local w = vim.api.nvim_win_get_width(target)
      local h = vim.api.nvim_win_get_height(target)
      if w >= h * 2 then
        vim.cmd("vsplit")
      else
        vim.cmd("split")
      end
    end
  end

  vim.cmd("terminal")
  vim.bo.buflisted = false
  vim.cmd("startinsert")
end

-- Fecha automaticamente a janela do terminal quando fazes 'exit' ou Ctrl+d
vim.api.nvim_create_autocmd("TermClose", {
  group = vim.api.nvim_create_augroup("auto-close-terminal", { clear = true }),
  callback = function(args)
    if vim.v.event.status == 0 then
      vim.schedule(function()
        if vim.api.nvim_buf_is_valid(args.buf) then
          vim.api.nvim_buf_delete(args.buf, { force = true })
        end
      end)
    end
  end,
})

vim.keymap.set("n", "<leader>t", open_tiled_terminal, { desc = "Abrir terminal (tiling)" })
vim.keymap.set({ "n", "t" }, [[<C-\>]], open_tiled_terminal, { desc = "Abrir/fechar terminal (tiling)" })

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
