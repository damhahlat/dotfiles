# Neovim Plugin Modularization Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace grouped Lazy.nvim plugin modules with one file per top-level plugin, co-locate LSP configuration, and make Conform formatting manual-only.

**Architecture:** Lazy.nvim already imports every module beneath `lua/plugins/`, so each new module will return exactly one top-level plugin spec. Existing nested dependency specs remain where they are. LSP server settings move into the `nvim-lspconfig` module; Conform's write event and `format_on_save` option are removed.

**Tech Stack:** Neovim Lua, lazy.nvim, nvim-lspconfig, conform.nvim

**Spec:** `docs/superpowers/specs/2026-09-07-nvim-plugin-modularization-design.md`

## Global Constraints

- Create no new plugins, dependencies, server installations, or formatter rules.
- Preserve existing plugin versions, options, mappings, and load triggers, except Conform's automatic formatting behavior.
- Every file in `lua/plugins/` returns one top-level Lazy.nvim plugin specification.
- Keep simple dependency specs nested in the plugin that uses them.
- Keep all LSP setup, diagnostics, attachment mappings, and server settings in `lua/plugins/lspconfig.lua`.
- Conform must be loaded and invoked only by `<leader>cf`; it must not configure `BufWritePre`, `format_on_save`, or an independent `ConformInfo` load trigger.

---

### Task 1: Split editor plugin specifications

**Files:**
- Create: `lua/plugins/telescope.lua`, `lua/plugins/toggleterm.lua`, `lua/plugins/tmux-navigator.lua`, `lua/plugins/mini.lua`, `lua/plugins/conform.lua`, `lua/plugins/vimtex.lua`
- Delete: `lua/plugins/editor.lua`
- Test: headless startup validation in Task 4

**Interfaces:**
- Consumes: Lazy.nvim's imported `plugins` namespace.
- Produces: one plugin specification return value from each listed module.

- [ ] **Step 1: Create one module for each existing editor spec**

Copy each top-level specification from `editor.lua` into its own module, changing only the outer `return { ... }` collection into `return { ... }` for the single specification. Preserve nested dependencies, keys, events, options, and callbacks.

- [ ] **Step 2: Make Conform manual-only**

Create `lua/plugins/conform.lua` with the existing `formatters_by_ft` table and the existing mapping. Do not include `event = "BufWritePre"`, `cmd = "ConformInfo"`, or `format_on_save`:

```lua
return {
  "stevearc/conform.nvim",
  keys = {
    {
      "<leader>cf",
      function() require("conform").format({ async = true }) end,
      desc = "Format",
    },
  },
  opts = {
    formatters_by_ft = {
      c = { "clang_format" },
      cpp = { "clang_format" },
      python = { "ruff_format" },
      lua = { "stylua" },
      sh = { "shfmt" },
      yaml = { "prettier" },
    },
  },
}
```

- [ ] **Step 3: Delete the replaced grouped module**

Remove `lua/plugins/editor.lua` only after all six new modules exist.

### Task 2: Split AI, Git, and UI plugin specifications

**Files:**
- Create: `lua/plugins/copilot.lua`, `lua/plugins/copilot-chat.lua`, `lua/plugins/gitsigns.lua`, `lua/plugins/fugitive.lua`, `lua/plugins/tokyonight.lua`, `lua/plugins/web-devicons.lua`, `lua/plugins/bufferline.lua`, `lua/plugins/lualine.lua`, `lua/plugins/which-key.lua`, `lua/plugins/neo-tree.lua`, `lua/plugins/indent-blankline.lua`, `lua/plugins/smoothie.lua`
- Delete: `lua/plugins/ai.lua`, `lua/plugins/git.lua`, `lua/plugins/ui.lua`
- Test: headless startup validation in Task 4

**Interfaces:**
- Consumes: the exact individual specifications currently returned from the grouped modules.
- Produces: one plugin specification return value per module, with all existing configuration retained.

- [ ] **Step 1: Extract AI and Git specifications**

Copy Copilot, CopilotChat, Gitsigns, and Fugitive to their corresponding single-plugin modules. Keep Copilot's pinned tag and filetype globals, CopilotChat's Plenary dependency and `<C-s>` mappings, Gitsigns attachment mappings, and Fugitive commands unchanged.

- [ ] **Step 2: Extract UI specifications**

Copy TokyoNight, web-devicons, Bufferline, Lualine, Which-key, Neo-tree, indent-blankline, and Smoothie to their corresponding single-plugin modules. Preserve priority, events, commands, keys, dependency lists, and configuration callbacks unchanged.

- [ ] **Step 3: Delete the replaced grouped modules**

Remove `lua/plugins/ai.lua`, `lua/plugins/git.lua`, and `lua/plugins/ui.lua` only after their corresponding module files exist.

### Task 3: Co-locate LSP plugin and server configuration

**Files:**
- Create: `lua/plugins/lspconfig.lua`, `lua/plugins/blink.lua`
- Delete: `lua/plugins/lsp.lua`, `lsp/clangd.lua`, `lsp/lua_ls.lua`, `lsp/pyright.lua`, and the empty `lsp/` directory
- Test: headless startup validation in Task 4

**Interfaces:**
- Consumes: `vim.lsp.config`, `vim.lsp.enable`, current server names, and the existing diagnostic and `LspAttach` setup.
- Produces: `lua/plugins/lspconfig.lua` containing the complete LSP integration and `lua/plugins/blink.lua` containing the completion integration.

- [ ] **Step 1: Create the LSP module**

Copy the `nvim-lspconfig` specification from `lua/plugins/lsp.lua` into `lua/plugins/lspconfig.lua`. Keep the current `servers` list, Mason/LazyDev dependencies, diagnostic configuration, attachment maps, inlay-hint support, and `vim.lsp.enable(servers)`.

Within its `config` callback, before `vim.lsp.enable(servers)`, add the migrated server configuration:

```lua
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
```

- [ ] **Step 2: Create the completion module**

Copy the `saghen/blink.cmp` specification unchanged into `lua/plugins/blink.lua`.

- [ ] **Step 3: Remove obsolete LSP modules**

Remove `lua/plugins/lsp.lua` and the three files under `lsp/`, then remove the now-empty `lsp/` directory.

### Task 4: Validate the reorganized configuration

**Files:**
- Verify: all `lua/plugins/*.lua` modules
- Verify: no legacy grouped modules or `lsp/` directory remain
- Test: headless Neovim startup and static configuration checks

**Interfaces:**
- Consumes: the final Lazy.nvim module collection.
- Produces: evidence that plugin discovery parses correctly and Conform has no automatic-save configuration.

- [ ] **Step 1: Check the final module layout**

Run:

```sh
find lua/plugins -maxdepth 1 -type f -name '*.lua' -print | sort
find lsp -maxdepth 1 -type f -print 2>/dev/null || true
```

Expected: one module for each top-level plugin; no files under `lsp/`.

- [ ] **Step 2: Confirm Conform has no save hook**

Run:

```sh
rg -n 'BufWritePre|format_on_save|ConformInfo' lua/plugins
rg -n '<leader>cf' lua/plugins/conform.lua
```

Expected: the first command prints no matches; the second prints the manual formatting mapping.

- [ ] **Step 3: Start Neovim headlessly**

Run:

```sh
nvim --headless '+lua require("config.lazy")' '+qa'
```

Expected: exit status 0 with no Lua errors.

- [ ] **Step 4: Inspect the final change set**

Because this directory is not a Git repository, use filesystem and content checks rather than `git diff`. Confirm that the legacy grouped modules and the standalone LSP directory are absent and that all replacement modules parse during headless startup.
