return {
  -- Inline autocomplete. Pinned: newer tags have broken in TT envs.
  {
    "github/copilot.vim",
    tag = "v1.50.0",
    -- Load when you start editing (so inline suggestions work) and register the
    -- :Copilot command with lazy (otherwise :Copilot is "ambiguous" vs :CopilotChat*).
    event = "InsertEnter",
    cmd = "Copilot",
    keys = {
      { "<leader>cp", "<cmd>Copilot disable<CR>",  desc = "Copilot disable" },
      { "<leader>cs", "<cmd>Copilot status<CR>",   desc = "Copilot status" },
    },
    init = function()
      vim.g.copilot_enabled = true
      vim.g.copilot_filetypes = { markdown = false, gitcommit = false, ["*"] = true }
    end,
  },

  {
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
  },
}

