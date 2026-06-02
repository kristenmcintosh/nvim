return {
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    build = ":UpdateRemotePlugins",
    dependencies = { "3rd/image.nvim" },
    ft = { "python", "quarto", "markdown" },
    init = function()
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_output_win_border = "rounded"
      vim.g.molten_wrap_output = true
      -- Floating popup window for output: doesn't overlap surrounding text.
      vim.g.molten_auto_open_output = true -- popup auto-opens after running a cell
      vim.g.molten_output_win_hide_on_leave = true -- and closes when you move the cursor away
      vim.g.molten_virt_text_output = false -- don't render output as inline virtual text
      vim.g.molten_virt_lines_off_by_1 = true -- correct alignment inside markdown code chunks
    end,
    keys = {
      { "<leader>mi", "<cmd>MoltenInit<cr>", desc = "Molten: init kernel" },
      { "<leader>me", "<cmd>MoltenEvaluateOperator<cr>", desc = "Molten: eval operator" },
      { "<leader>ml", "<cmd>MoltenEvaluateLine<cr>", desc = "Molten: eval line" },
      { "<leader>mr", "<cmd>MoltenReevaluateCell<cr>", desc = "Molten: reeval cell" },
      { "<leader>mv", ":<C-u>MoltenEvaluateVisual<cr>gv", mode = "v", desc = "Molten: eval visual" },
      { "<leader>mo", "<cmd>MoltenShowOutput<cr>", desc = "Molten: show output" },
      { "<leader>mh", "<cmd>MoltenHideOutput<cr>", desc = "Molten: hide output" },
      { "<leader>md", "<cmd>MoltenDelete<cr>", desc = "Molten: delete cell" },
    },
  },
}
