return {
  {
    "RRethy/base16-nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local config_dir = vim.fn.stdpath("config")
      package.path = package.path .. ";" .. config_dir .. "/?.lua"

      local function make_transparent()
        vim.api.nvim_set_hl(0, "Normal", { bg = "none", ctermbg = "none" })
        vim.api.nvim_set_hl(0, "NormalNC", { bg = "none", ctermbg = "none" })
        vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none", ctermbg = "none" })
        vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { bg = "none", ctermbg = "none" })
        -- Popups (K, gl, autocomplete) ficam com fundo do tema matugen + borda limpa para serem legíveis
        local float_hl = vim.api.nvim_get_hl(0, { name = "Pmenu", link = false })
        local border_hl = vim.api.nvim_get_hl(0, { name = "TelescopeBorder", link = false })
        vim.api.nvim_set_hl(0, "NormalFloat", { fg = float_hl.fg, bg = float_hl.bg })
        vim.api.nvim_set_hl(0, "FloatBorder", { fg = border_hl.fg, bg = float_hl.bg })
      end

      -- Reaplica transparência de forma determinística sempre que o matugen recarregar o base16
      local base16 = require("base16-colorscheme")
      local orig_setup = base16.setup
      base16.setup = function(...)
        local res = orig_setup(...)
        vim.schedule(make_transparent)
        return res
      end

      local ok, matugen = pcall(require, "matugen")
      if ok and matugen.setup then
        matugen.setup()
        make_transparent()
      end
    end,
    },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
          "nvim-tree/nvim-web-devicons"
        },
        opts = {
          options = {
            theme = "auto",
            globalstatus = true,
          },
        },
  }
}
