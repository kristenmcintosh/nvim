return {
  {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      default_file_explorer = false, -- keep neo-tree as the sidebar
      view_options = { show_hidden = true },
      keymaps = {
        ["<C-h>"] = false, -- don't shadow window-nav
        ["<C-l>"] = false,
      },
    },
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Oil: open parent directory" },
    },
  },
}
