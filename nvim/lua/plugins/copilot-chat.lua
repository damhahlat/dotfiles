return {
  "CopilotC-Nvim/CopilotChat.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = { "CopilotChat", "CopilotChatToggle" },
  keys = {
    { "<leader>cc", "<cmd>CopilotChatToggle<CR>", mode = { "n", "v" }, desc = "Copilot chat" },
  },
  opts = {
    window = { layout = "vertical", width = 0.35 },
    mappings = {
      submit_prompt = {
        normal = "<C-s>",
        insert = "<C-s>",
      },
    },
  },
}
