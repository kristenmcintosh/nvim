return {
  {
    "3rd/image.nvim",
    build = false, -- the magick rock is fetched via lazy's rocks integration
    opts = {
      backend = "kitty", -- Ghostty (cmux) speaks the Kitty graphics protocol
      processor = "magick_cli", -- shells out to imagemagick; no luarock needed
      integrations = {
        markdown = {
          enabled = true,
          clear_in_insert_mode = false,
          download_remote_images = true,
          only_render_image_at_cursor = false,
          filetypes = { "markdown", "quarto" },
        },
      },
      max_width = 100,
      max_height = 30,
      max_height_window_percentage = 50,
      window_overlap_clear_enabled = true,
    },
  },
}
