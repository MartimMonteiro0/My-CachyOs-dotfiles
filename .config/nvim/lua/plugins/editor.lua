return {
  -- Barra lateral de ficheiros (estilo VS Code)
  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Barra lateral de ficheiros" },
    },
    opts = {
      view = { width = 32 },
      renderer = { group_empty = true },
    },
  },

  -- Animação suave do cursor (tipo Neovide) no terminal
  {
    "sphamba/smear-cursor.nvim",
    event = "VeryLazy",
    opts = {},
  },

  -- Explorador de ficheiros minimalista (edita pastas como um ficheiro normal)
  {
    "stevearc/oil.nvim",
    cmd = "Oil",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "-", "<cmd>Oil<CR>", desc = "Abrir explorador (Oil)" },
    },
    opts = {
      view_options = { show_hidden = true },
    },
  },

  -- Indicadores de Git na margem + ações por bloco
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local map = function(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = "Git: " .. desc })
        end
        map("]c", function() gs.nav_hunk("next") end, "Próxima alteração")
        map("[c", function() gs.nav_hunk("prev") end, "Alteração anterior")
        map("<leader>gp", gs.preview_hunk, "Pré-visualizar alteração")
        map("<leader>gr", gs.reset_hunk, "Reverter alteração")
        map("<leader>gb", gs.blame_line, "Blame da linha")
      end,
    },
  },

  -- Git completo dentro do Neovim (:Git)
  {
    "tpope/vim-fugitive",
    cmd = "Git",
    keys = {
      { "<leader>gs", "<cmd>Git<CR>", desc = "Git status (Fugitive)" },
    },
  },

  -- Histórico visual de Undo
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>u", "<cmd>UndotreeToggle<CR>", desc = "Undotree" },
    },
  },

  -- Fecha automaticamente parênteses, aspas e chavetas
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  -- Pré-visualização de cores CSS/hex no código
  {
    "brenoprata10/nvim-highlight-colors",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },

  -- Menu de ajuda interativo ao carregar em <Space>
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "Find / Format" },
        { "<leader>g", group = "Git" },
        { "<leader>c", group = "Code / Explorer" },
        { "<leader>r", group = "Rename" },
        { "<leader>s", group = "Splits (Janelas)" },
      },
    },
  },
}
