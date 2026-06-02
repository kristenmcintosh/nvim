return {
  {
    "GCBallesteros/jupytext.nvim",
    lazy = false, -- needs to register early so .ipynb files open as text
    opts = {
      style = "markdown", -- open .ipynb as a markdown buffer with code fences
      output_extension = "md",
      force_ft = "markdown",
    },
  },
}
