return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    delay = 300,
    spec = {
      { "<leader>f", group = "find" },
      { "<leader>g", group = "git" },
      { "<leader>c", group = "code / copilot" },
      { "<leader>a", group = "ai" },
      { "<leader>s", group = "split" },
      { "<leader>x", group = "diagnostics" },
    },
  },
}
