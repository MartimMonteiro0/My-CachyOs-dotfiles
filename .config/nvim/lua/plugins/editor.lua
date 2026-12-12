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
      on_attach = function(bufnr)
        local api = require("nvim-tree.api")
        api.config.mappings.default_on_attach(bufnr)

        -- Tecla 's' no NvimTree abre o ficheiro dividindo a maior janela livre (módulo tiling)
        vim.keymap.set("n", "s", function()
          local node = api.tree.get_node_under_cursor()
          if not node or node.type == "directory" then
            api.node.open.edit()
            return
          end

          if not require("config.tiling").open_file(node.absolute_path) then
            api.node.open.edit()
          end
        end, { buffer = bufnr, noremap = true, silent = true, desc = "Abrir em Smart Split (equilibrado)" })
      end,
    },
  },

  -- Scroll animado suave para Ctrl+d / Ctrl+u / zz
  {
    "karb94/neoscroll.nvim",
    event = "VeryLazy",
    opts = {
      duration_multiplier = 0.5,
    },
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

  -- Diff visual estilo Zed/VS Code (lista de ficheiros alterados à direita + diff lado a lado)
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      {
        "<leader>gd",
        function()
          local lib = require("diffview.lib")
          if next(lib.views) == nil then
            vim.cmd("DiffviewOpen")
          else
            vim.cmd("DiffviewClose")
          end
        end,
        desc = "Git: abrir/fechar Diffview",
      },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "Git: histórico deste ficheiro" },
    },
    opts = {
      file_panel = {
        win_config = {
          position = "right",
          width = 35,
        },
      },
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

  -- Textobjects inteligentes (cia, daa, cin(, cil", etc.)
  {
    "nvim-mini/mini.ai",
    version = "*",
    event = "VeryLazy",
    opts = {
      n_lines = 500,
    },
  },

  -- Manipular aspas, parênteses e tags à volta de texto (sa, sd, sr)
  {
    "nvim-mini/mini.surround",
    version = "*",
    event = "VeryLazy",
    opts = {},
  },

  -- Renderização visual de ficheiros Markdown (.md) estilo GitHub dentro do Neovim
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      completions = {
        blink = { enabled = true },
      },
    },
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
