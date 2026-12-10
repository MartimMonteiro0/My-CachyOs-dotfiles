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

        -- Tecla 's' no NvimTree abre o ficheiro sempre dividindo a MAIOR janela livre (grelha equilibrada)
        vim.keymap.set("n", "s", function()
          local node = api.tree.get_node_under_cursor()
          if not node or node.type == "directory" then
            api.node.open.edit()
            return
          end

          -- Escolhe a janela de código com MAIOR área (assim 1 -> 2 -> 3 -> 4 forma sempre 2x2 equilibrado)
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

          if not target then
            api.node.open.edit()
            return
          end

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

          vim.cmd.edit(vim.fn.fnameescape(node.absolute_path))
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
