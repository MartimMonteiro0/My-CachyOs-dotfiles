vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- LazyGit in a right-hand split (<leader>gg) — zero extra plugins
local lg_buf = nil
local lg_win = nil

vim.keymap.set("n", "<leader>gg", function()
  if vim.fn.executable("lazygit") == 0 then
    vim.notify("lazygit not found in PATH", vim.log.levels.ERROR)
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
end, { desc = "Toggle LazyGit on the right" })
