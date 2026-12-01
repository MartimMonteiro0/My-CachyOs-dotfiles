 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#1e1e2e',
    base01 = '#313244',
    base02 = '#3a3b50',
    base03 = '#6c7086',
    base04 = '#a6adc8',
    base05 = '#cdd6f4',
    base06 = '#cdd6f4',
    base07 = '#cdd6f4',
    base08 = '#f38ba8',
    base09 = '#f9e2af',
    base0A = '#f2cdcd',
    base0B = '#f5e0dc',
    base0C = '#f6d488',
    base0D = '#e9a396',
    base0E = '#e99696',
    base0F = '#f4bebe',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#cdd6f4',          bg = '#1e1e2e' })
  hi('TelescopeBorder',         { fg = '#6c7086',             bg = '#1e1e2e' })
  hi('TelescopePromptNormal',   { fg = '#cdd6f4',          bg = '#1e1e2e' })
  hi('TelescopePromptBorder',   { fg = '#6c7086',             bg = '#1e1e2e' })
  hi('TelescopePromptPrefix',   { fg = '#f5e0dc',             bg = '#1e1e2e' })
  hi('TelescopePromptCounter',  { fg = '#a6adc8',  bg = '#1e1e2e' })
  hi('TelescopePromptTitle',    { fg = '#1e1e2e',             bg = '#f5e0dc' })
  hi('TelescopePreviewTitle',   { fg = '#1e1e2e',             bg = '#f2cdcd' })
  hi('TelescopeResultsTitle',   { fg = '#1e1e2e',             bg = '#f9e2af' })
  hi('TelescopeSelection',      { fg = '#cdd6f4',          bg = '#3a3b50' })
  hi('TelescopeSelectionCaret', { fg = '#f5e0dc',             bg = '#3a3b50' })
  hi('TelescopeMatching',       { fg = '#f5e0dc',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#cdd6f4',          bg = '#1e1e2e' })
  hi('MiniPickBorder',         { fg = '#6c7086',             bg = '#1e1e2e' })
  hi('MiniPickPrompt',   { fg = '#cdd6f4',          bg = '#1e1e2e' })
  hi('MiniPickPromptPrefix',   { fg = '#f5e0dc',             bg = '#1e1e2e' })
  hi('MiniPickBorderText',    { fg = '#1e1e2e',             bg = '#f5e0dc' })
  hi('MiniPickMatchCurrent',      { fg = '#cdd6f4',          bg = '#3a3b50' })
  hi('MiniPickPromptCaret', { fg = '#f5e0dc',             bg = '#3a3b50' })
  hi('MiniPickMatchRanges',       { fg = '#f5e0dc',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
