return {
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

  {
    "karb94/neoscroll.nvim",
    event = "VeryLazy",
    opts = {
      duration_multiplier = 0.5,
    },
  },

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

  {
    "tpope/vim-fugitive",
    cmd = "Git",
    keys = {
      { "<leader>gs", "<cmd>Git<CR>", desc = "Git status (Fugitive)" },
    },
  },

  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>u", "<cmd>UndotreeToggle<CR>", desc = "Undotree" },
    },
  },

  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  {
    "nvim-mini/mini.ai",
    version = "*",
    event = "VeryLazy",
    opts = {
      n_lines = 500,
    },
  },

  {
    "nvim-mini/mini.surround",
    version = "*",
    event = "VeryLazy",
    opts = {},
  },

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

  {
    "brenoprata10/nvim-highlight-colors",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },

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
