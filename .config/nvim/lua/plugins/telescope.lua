return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  keys = {
    { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Procurar ficheiros" },
    { "<leader>fg", function() require("telescope.builtin").live_grep() end, desc = "Procurar texto no projeto" },
    { "<leader>fw", function() require("telescope.builtin").grep_string() end, desc = "Procurar palavra sob o cursor" },
    { "<leader>fb", function() require("telescope.builtin").buffers() end, desc = "Buffers abertos" },
    { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Ajuda do Neovim" },
    { "<leader>fd", function() require("telescope.builtin").diagnostics() end, desc = "Diagnósticos / Erros" },
  },
  config = function()
    local telescope = require("telescope")
    local actions = require("telescope.actions")
    local action_state = require("telescope.actions.state")

    local function open_in_smart_split(prompt_bufnr)
      local entry = action_state.get_selected_entry()
      actions.close(prompt_bufnr)
      if not entry then
        return
      end
      local path = entry.path or entry.filename or entry[1]
      if not path then
        return
      end
      if require("config.tiling").open_file(path) and entry.lnum then
        pcall(vim.api.nvim_win_set_cursor, 0, { entry.lnum, math.max((entry.col or 1) - 1, 0) })
      end
    end

    telescope.setup({
      defaults = {
        file_ignore_patterns = { "node_modules", ".git/" },
        mappings = {
          i = { ["<C-s>"] = open_in_smart_split },
          n = { ["<C-s>"] = open_in_smart_split },
        },
      },
    })
    pcall(telescope.load_extension, "fzf")
  end,
}
