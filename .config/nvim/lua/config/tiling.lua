local M = {}

-- Filetypes auxiliares que o tiling ignora ao escolher ou trocar janelas
local IGNORED_FILETYPES = {
  NvimTree = true,
  undotree = true,
  diff = true,
  DiffviewFiles = true,
  DiffviewFileHistory = true,
  qf = true,
  help = true,
  TelescopePrompt = true,
  lazy = true,
  mason = true,
}

local NVIM_TREE_WIDTH = 32
local zoom_state = {}

function M.is_tilable(win)
  win = win or 0
  if not vim.api.nvim_win_is_valid(win) then
    return false
  end
  if vim.api.nvim_win_get_config(win).relative ~= "" then
    return false
  end
  local buf = vim.api.nvim_win_get_buf(win)
  if IGNORED_FILETYPES[vim.bo[buf].filetype] then
    return false
  end
  if vim.b[buf].tiling_ignore then
    return false
  end
  return true
end

function M.is_empty_buf(buf)
  return vim.api.nvim_buf_get_name(buf) == ""
    and vim.bo[buf].buftype == ""
    and not vim.bo[buf].modified
    and vim.api.nvim_buf_line_count(buf) == 1
    and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
end

function M.list_tilable_wins()
  local wins = {}
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if M.is_tilable(win) then
      table.insert(wins, win)
    end
  end
  return wins
end

function M.find_largest_win()
  local target = nil
  local max_area = -1
  for _, win in ipairs(M.list_tilable_wins()) do
    local area = vim.api.nvim_win_get_width(win) * vim.api.nvim_win_get_height(win)
    if area >= max_area then
      max_area = area
      target = win
    end
  end
  return target
end

local function clear_zoom()
  zoom_state[vim.api.nvim_get_current_tabpage()] = nil
end

--- Divide uma janela de forma equilibrada (vsplit se w >= h * 2, senão split).
--- opts.use_largest: escolhe a maior janela de código do tab atual
--- opts.reuse_empty: reutiliza a janela se tiver um buffer vazio sem alterações
function M.smart_split(opts)
  opts = opts or {}
  local target

  if opts.use_largest then
    target = M.find_largest_win()
    if not target then
      return nil
    end
    vim.api.nvim_set_current_win(target)
  else
    target = vim.api.nvim_get_current_win()
    if not M.is_tilable(target) then
      return nil
    end
  end

  if opts.reuse_empty and M.is_empty_buf(vim.api.nvim_win_get_buf(target)) then
    return target
  end

  clear_zoom()
  local w = vim.api.nvim_win_get_width(target)
  local h = vim.api.nvim_win_get_height(target)
  if w >= h * 2 then
    vim.cmd("vsplit")
  else
    vim.cmd("split")
  end

  return vim.api.nvim_get_current_win()
end

function M.open_file(path)
  local win = M.smart_split({ use_largest = true, reuse_empty = true })
  if not win then
    return false
  end
  vim.cmd.edit(vim.fn.fnameescape(path))
  return true
end

function M.equalize()
  clear_zoom()
  vim.cmd("wincmd =")
  -- Mantém a largura fixa do NvimTree após equalizar
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == "NvimTree" then
      pcall(vim.api.nvim_win_set_width, win, NVIM_TREE_WIDTH)
    end
  end
end

function M.is_zoomed()
  return zoom_state[vim.api.nvim_get_current_tabpage()] ~= nil
end

function M.toggle_zoom()
  local tab = vim.api.nvim_get_current_tabpage()
  local state = zoom_state[tab]

  if state then
    zoom_state[tab] = nil
    pcall(vim.cmd, state.restore_cmd)
    return false
  end

  if #M.list_tilable_wins() <= 1 or not M.is_tilable(0) then
    return false
  end

  zoom_state[tab] = {
    restore_cmd = vim.fn.winrestcmd(),
  }
  vim.cmd("wincmd _")
  vim.cmd("wincmd |")
  return true
end

--- Redimensionamento direcional previsível (não inverte nas bordas)
function M.resize(dir, amount)
  amount = amount or 3
  clear_zoom()
  local cur = vim.fn.winnr()

  if dir == "left" or dir == "right" then
    local has_right = vim.fn.winnr("l") ~= cur
    local has_left = vim.fn.winnr("h") ~= cur
    if not has_right and not has_left then
      return
    end
    local delta = (dir == "right") and amount or -amount
    if not has_right then
      delta = -delta
    end
    vim.cmd("vertical resize " .. (delta >= 0 and "+" or "") .. delta)
  elseif dir == "up" or dir == "down" then
    local has_down = vim.fn.winnr("j") ~= cur
    local has_up = vim.fn.winnr("k") ~= cur
    if not has_down and not has_up then
      return
    end
    local delta = (dir == "down") and amount or -amount
    if not has_down then
      delta = -delta
    end
    vim.cmd("resize " .. (delta >= 0 and "+" or "") .. delta)
  end
end

--- Troca a janela atual com a janela vizinha na direção indicada ("h", "j", "k", "l")
function M.swap(dir)
  local cur_win = vim.api.nvim_get_current_win()
  if not M.is_tilable(cur_win) then
    return false
  end

  local cur_nr = vim.fn.winnr()
  local target_nr = vim.fn.winnr(dir)
  if target_nr == cur_nr then
    return false
  end

  local target_win = vim.fn.win_getid(target_nr)
  if not M.is_tilable(target_win) then
    return false
  end

  local cur_buf = vim.api.nvim_win_get_buf(cur_win)
  local target_buf = vim.api.nvim_win_get_buf(target_win)
  local cur_view = vim.api.nvim_win_call(cur_win, vim.fn.winsaveview)
  local target_view = vim.api.nvim_win_call(target_win, vim.fn.winsaveview)

  vim.api.nvim_win_set_buf(cur_win, target_buf)
  vim.api.nvim_win_set_buf(target_win, cur_buf)
  vim.api.nvim_win_call(cur_win, function()
    vim.fn.winrestview(target_view)
  end)
  vim.api.nvim_win_call(target_win, function()
    vim.fn.winrestview(cur_view)
  end)
  vim.api.nvim_set_current_win(target_win)
  return true
end

function M.rotate()
  if not M.is_tilable(0) then
    return
  end
  clear_zoom()
  vim.cmd("wincmd r")
end

function M.close_win()
  local buf = vim.api.nvim_get_current_buf()
  clear_zoom()
  if vim.bo[buf].buftype == "terminal" and not vim.b[buf].tiling_ignore then
    vim.api.nvim_buf_delete(buf, { force = true })
    return
  end
  pcall(vim.cmd, "close")
end

-- Reequilibra automaticamente ao redimensionar a janela do terminal do SO
vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("tiling-auto-equalize", { clear = true }),
  callback = function()
    M.equalize()
  end,
})

return M
