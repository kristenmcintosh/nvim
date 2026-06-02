return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "frappe",
      integrations = {
        aerial = true,
        cmp = true,
        gitsigns = true,
        mason = true,
        neotree = true,
        noice = true,
        notify = true,
        treesitter = true,
        which_key = true,
        telescope = { enabled = true },
        native_lsp = { enabled = true },
        render_markdown = true,
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-frappe",
    },
  },
}
