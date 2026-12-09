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
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none", ctermbg = "none" })
        vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none", ctermbg = "none" })
        vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { bg = "none", ctermbg = "none" })
      end

    
      local sig = vim.uv.new_signal()
      sig:start("sigusr1", vim.schedule_wrap(function()
        vim.defer_fn(make_transparent, 50)
      end))

    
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
