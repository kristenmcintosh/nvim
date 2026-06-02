return {
  {
    "epwalsh/obsidian.nvim",
    version = "*",
    lazy = true,
    ft = "markdown",
    event = {
      "BufReadPre " .. vim.fn.expand("~") .. "/projects/my-website/src/writing/notes/**.md",
      "BufNewFile " .. vim.fn.expand("~") .. "/projects/my-website/src/writing/notes/**.md",
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      workspaces = {
        {
          name = "notes",
          path = "~/projects/my-website/src/writing/notes",
        },
      },
      completion = {
        -- LazyVim ships blink.cmp now, not nvim-cmp. Disable nvim-cmp integration
        -- so obsidian.nvim stops trying to require the missing `cmp` module.
        nvim_cmp = false,
        blink = true,
        min_chars = 2,
      },
      notes_subdir = "notes",
      new_notes_location = "notes_subdir",
      preferred_link_style = "wiki",
      disable_frontmatter = false,
      ui = {
        enable = false, -- defer to render-markdown.nvim instead
      },
      attachments = {
        img_folder = "assets",
      },
    },
    keys = {
      { "<leader>on", "<cmd>ObsidianNew<cr>", desc = "Obsidian: new note" },
      { "<leader>oo", "<cmd>ObsidianQuickSwitch<cr>", desc = "Obsidian: quick switch" },
      { "<leader>os", "<cmd>ObsidianSearch<cr>", desc = "Obsidian: grep notes" },
      { "<leader>ot", "<cmd>ObsidianToday<cr>", desc = "Obsidian: today's note" },
      { "<leader>ob", "<cmd>ObsidianBacklinks<cr>", desc = "Obsidian: backlinks" },
      { "<leader>of", "<cmd>ObsidianFollowLink<cr>", desc = "Obsidian: follow link" },
      { "<leader>ol", "<cmd>ObsidianLink<cr>", desc = "Obsidian: link selection", mode = "v" },
    },
  },
}
