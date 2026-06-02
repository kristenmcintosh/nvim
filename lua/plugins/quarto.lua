return {
  {
    "quarto-dev/quarto-nvim",
    ft = { "quarto" },
    dependencies = {
      "jmbuhr/otter.nvim", -- LSP-in-codeblocks (so basedpyright works inside ```{python} cells)
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {
      lspFeatures = {
        languages = { "python", "r", "julia", "bash", "lua" },
        chunks = "all",
        diagnostics = { enabled = true, triggers = { "BufWritePost" } },
        completion = { enabled = true },
      },
      codeRunner = {
        enabled = true,
        default_method = "molten",
      },
    },
    keys = {
      { "<leader>qp", "<cmd>QuartoPreview<cr>", desc = "Quarto: preview", ft = "quarto" },
      { "<leader>qq", "<cmd>QuartoClosePreview<cr>", desc = "Quarto: close preview", ft = "quarto" },
      { "<leader>qa", function() require("quarto.runner").run_all() end, desc = "Quarto: run all", ft = "quarto" },
      { "<leader>qr", function() require("quarto.runner").run_above() end, desc = "Quarto: run above", ft = "quarto" },
      { "<leader>qc", function() require("quarto.runner").run_cell() end, desc = "Quarto: run cell", ft = "quarto" },
      { "<leader>ql", function() require("quarto.runner").run_line() end, desc = "Quarto: run line", ft = "quarto" },
    },
  },
}
