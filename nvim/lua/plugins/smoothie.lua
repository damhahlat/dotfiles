return {
  "psliwka/vim-smoothie",
  event = "VeryLazy",
  init = function()
    vim.g.smoothie_update_interval = 20
    vim.g.smoothie_speed_constant_factor = 10
  end,
  config = function()
    vim.keymap.set({ "n", "x" }, "<C-d>", "<Plug>(SmoothieDownwards)", { remap = true, silent = true })
    vim.keymap.set({ "n", "x" }, "<C-u>", "<Plug>(SmoothieUpwards)", { remap = true, silent = true })
  end,
}
