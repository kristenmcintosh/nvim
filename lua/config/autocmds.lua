-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

-- Fold $$...$$ display-math blocks so the source collapses to a single placeholder line.
-- Inline math is concealed by render-markdown; this targets the multiline blocks.
_G.math_fold_expr = function(lnum)
  local line = vim.fn.getline(lnum)
  if not line:match("^%s*%$%$%s*$") then
    return "="
  end
  -- Determine whether this $$ is an opener or closer by counting $$ above it.
  local seen = 0
  for i = 1, lnum - 1 do
    if vim.fn.getline(i):match("^%s*%$%$%s*$") then
      seen = seen + 1
    end
  end
  return seen % 2 == 0 and ">1" or "<1"
end

_G.math_fold_text = function()
  return "  $$ … $$  (math, za to expand)"
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "quarto" },
  callback = function()
    vim.opt_local.conceallevel = 2
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.foldmethod = "expr"
    vim.opt_local.foldexpr = "v:lua.math_fold_expr(v:lnum)"
    vim.opt_local.foldtext = "v:lua.math_fold_text()"
    vim.opt_local.fillchars:append({ fold = " " })
    vim.opt_local.foldlevel = 0 -- start with math folded
  end,
})
