return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = true,
      current_line_blame_opts = { delay = 600 },
      on_attach = function(buf)
        local gs = require("gitsigns")
        local function m(k, fn, d) vim.keymap.set("n", k, fn, { buffer = buf, desc = d }) end
        m("]c", gs.next_hunk,    "Next hunk")
        m("[c", gs.prev_hunk,    "Prev hunk")
        m("<leader>gp", gs.preview_hunk, "Preview hunk")
        m("<leader>gb", gs.blame_line,   "Blame line")
        m("<leader>gd", gs.diffthis,     "Diff this")
      end,
    },
  },

  { "tpope/vim-fugitive", cmd = { "Git", "G" } },
}

