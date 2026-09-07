return {
  "github/copilot.vim",
  tag = "v1.50.0",
  event = "InsertEnter",
  cmd = "Copilot",
  keys = {
    { "<leader>cp", "<cmd>Copilot disable<CR>", desc = "Copilot disable" },
    { "<leader>cs", "<cmd>Copilot status<CR>", desc = "Copilot status" },
  },
  init = function()
    vim.g.copilot_enabled = true
    vim.g.copilot_filetypes = { markdown = false, gitcommit = false, ["*"] = true }
  end,
}
