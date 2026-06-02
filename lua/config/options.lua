-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.o.autoread = true

-- Pin the Python provider to our isolated nvim venv (used by molten, render-markdown math, etc.)
vim.g.python3_host_prog = vim.fn.expand("~/.virtualenvs/nvim/bin/python")

-- Make .qmd files load as filetype "quarto" so quarto-nvim and render-markdown activate.
vim.filetype.add({
  extension = {
    qmd = "quarto",
  },
})

-- miniconda's Python can't find Homebrew dylibs by default. Extend the fallback search
-- path so subprocesses (cairosvg, magick, etc.) load libcairo/libpng correctly.
do
  local extra = "/opt/homebrew/lib"
  local cur = vim.env.DYLD_FALLBACK_LIBRARY_PATH or ""
  if not cur:find(extra, 1, true) then
    vim.env.DYLD_FALLBACK_LIBRARY_PATH = (cur ~= "" and cur .. ":" or "") .. extra
  end
end
