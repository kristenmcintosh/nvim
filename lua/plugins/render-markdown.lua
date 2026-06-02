return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    ft = { "markdown", "quarto" },
    opts = {
      file_types = { "markdown", "quarto" },
      heading = { width = "block", left_pad = 0, right_pad = 4 },
      code = { width = "block", right_pad = 4, sign = false },
      bullet = { right_pad = 1 },
      checkbox = {
        unchecked = { icon = "󰄱 " },
        checked = { icon = " " },
      },
      -- Math: render $...$ and $$...$$ via pylatexenc (installed in the nvim venv).
      latex = {
        enabled = true,
        converter = vim.fn.expand("~/.virtualenvs/nvim/bin/latex2text"),
        highlight = "@markup.math",
        top_pad = 0,
        bottom_pad = 0,
      },
    },
  },
}
