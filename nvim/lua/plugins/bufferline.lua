return {
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
  keys = {
    { "<leader>bc", "<cmd>bdelete<CR>", desc = "Close buffer" },
    { "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other buffers" },
  },
  opts = {
    options = {
      show_buffer_close_icons = true,
      show_close_icon = true,
      separator_style = "thin",
    },
  },
}
