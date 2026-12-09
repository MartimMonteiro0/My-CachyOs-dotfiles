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
    telescope.setup({
      defaults = {
        file_ignore_patterns = { "node_modules", ".git/" },
      },
    })
    pcall(telescope.load_extension, "fzf")
  end,
}
