local servers = { "clangd", "pyright", "ruff", "lua_ls", "bashls", "yamlls", "ols" }

return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    { "mason-org/mason.nvim", opts = { ui = { border = "rounded" } } },
    {
      "mason-org/mason-lspconfig.nvim",
      opts = { ensure_installed = servers },
    },
    {
      "folke/lazydev.nvim",
      ft = "lua",
      opts = {
        library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } },
      },
    },
  },
  config = function()
    vim.diagnostic.config({
      severity_sort = true,
      virtual_text = { spacing = 2, prefix = "●" },
      float = { border = "rounded", source = "if_many" },
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = "E",
          [vim.diagnostic.severity.WARN] = "W",
          [vim.diagnostic.severity.INFO] = "I",
          [vim.diagnostic.severity.HINT] = "H",
        },
      },
    })

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("tt_lsp_attach", { clear = true }),
      callback = function(ev)
        local function m(k, fn, d) vim.keymap.set("n", k, fn, { buffer = ev.buf, desc = "LSP: " .. d }) end
        m("gd", vim.lsp.buf.definition, "definition")
        m("gr", vim.lsp.buf.references, "references")
        m("gI", vim.lsp.buf.implementation, "implementation")
        m("K", vim.lsp.buf.hover, "hover")
        m("<leader>cr", vim.lsp.buf.rename, "rename")
        m("<leader>ca", vim.lsp.buf.code_action, "code action")

        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client and client:supports_method("textDocument/inlayHint") then
          vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
        end
      end,
    })

    vim.lsp.config("clangd", {
      cmd = { "clangd", "--background-index", "--clang-tidy", "--header-insertion=never" },
      root_markers = { "compile_commands.json", ".clangd", ".git" },
    })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          diagnostics = { globals = { "vim" } },
          workspace = { checkThirdParty = false },
          telemetry = { enable = false },
        },
      },
    })

    vim.lsp.config("pyright", {
      settings = { python = { analysis = { typeCheckingMode = "basic" } } },
    })

    vim.lsp.enable(servers)
  end,
}
