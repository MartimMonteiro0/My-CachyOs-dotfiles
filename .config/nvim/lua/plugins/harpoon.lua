return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },
  keys = {
    { "<leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon: add file" },
    { "<C-e>", function() local h = require("harpoon"); h.ui:toggle_quick_menu(h:list()) end, desc = "Harpoon: toggle menu" },
    { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon: file 1" },
    { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon: file 2" },
    { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon: file 3" },
    { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon: file 4" },
    { "<C-p>", function() require("harpoon"):list():prev() end, desc = "Harpoon: previous file" },
    { "<C-n>", function() require("harpoon"):list():next() end, desc = "Harpoon: next file" },
    {
      "<leader>fl",
      function()
        local harpoon = require("harpoon")
        local conf = require("telescope.config").values
        local themes = require("telescope.themes")
        local file_paths = {}
        for _, item in ipairs(harpoon:list().items) do
          table.insert(file_paths, item.value)
        end
        require("telescope.pickers")
          .new(themes.get_ivy({ prompt_title = "Harpoon" }), {
            finder = require("telescope.finders").new_table({ results = file_paths }),
            previewer = conf.file_previewer({}),
            sorter = conf.generic_sorter({}),
          })
          :find()
      end,
      desc = "Harpoon: open in Telescope",
    },
  },
  opts = {},
}
