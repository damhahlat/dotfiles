# Neovim Plugin Modularization Design

## Goal

Make the Lazy.nvim configuration easier to navigate by keeping exactly one top-level plugin specification per file. Disable Conform's automatic formatting on save, retaining manual formatting through a keymap. Co-locate LSP configuration with the `nvim-lspconfig` plugin specification.

## Scope

- Split existing grouped files in `lua/plugins/` into flat, single-plugin Lua modules.
- Keep simple dependency specifications nested with the plugin that uses them.
- Move the existing `clangd`, `lua_ls`, and `pyright` settings into the LSP plugin module.
- Remove the standalone `lsp/` directory after its settings are migrated.
- Make Conform load and format only through `<leader>cf`.
- Preserve all other plugin options, mappings, load triggers, and plugin versions.

No new plugins, dependencies, server installations, or formatting rules will be introduced.

## Module Layout

Lazy.nvim already imports the `plugins` namespace, which discovers every Lua module under `lua/plugins/`. The target is a flat directory with a module for each current top-level plugin specification.

Representative modules:

- `lua/plugins/telescope.lua`
- `lua/plugins/toggleterm.lua`
- `lua/plugins/tmux-navigator.lua`
- `lua/plugins/mini.lua`
- `lua/plugins/conform.lua`
- `lua/plugins/vimtex.lua`
- `lua/plugins/lspconfig.lua`
- `lua/plugins/blink.lua`
- `lua/plugins/gitsigns.lua`
- `lua/plugins/fugitive.lua`
- `lua/plugins/treesitter.lua`
- `lua/plugins/tokyonight.lua`
- `lua/plugins/web-devicons.lua`
- `lua/plugins/bufferline.lua`
- `lua/plugins/lualine.lua`
- `lua/plugins/which-key.lua`
- `lua/plugins/neo-tree.lua`
- `lua/plugins/indent-blankline.lua`
- `lua/plugins/smoothie.lua`
- `lua/plugins/copilot.lua`
- `lua/plugins/copilot-chat.lua`

Each module will return one Lazy.nvim plugin specification. Nested dependencies, such as Telescope's Plenary and FZF extension, Neo-tree's UI dependencies, and LSP's Mason and LazyDev dependencies, remain part of their parent specification rather than becoming standalone files.

The original grouped modules (`ai.lua`, `editor.lua`, `git.lua`, `lsp.lua`, and `ui.lua`) will be removed once their specifications have been relocated.

## LSP Design

`lua/plugins/lspconfig.lua` will own the entire LSP integration:

- The `nvim-lspconfig` plugin spec and existing load event.
- Mason, Mason-LSPConfig, and LazyDev dependency configuration.
- Diagnostic display configuration and the `LspAttach` autocmd/keymaps.
- The server list supplied to Mason and `vim.lsp.enable`.
- Existing per-server configuration for `clangd`, `lua_ls`, and `pyright`, expressed directly in the module before enabling servers.

This removes the separate `lsp/clangd.lua`, `lsp/lua_ls.lua`, and `lsp/pyright.lua` files and their directory. Server configuration stays discoverable beside the plugin that consumes it.

## Formatting Behavior

`lua/plugins/conform.lua` will contain Conform's current formatter mapping and `<leader>cf` mapping. It will not use the `BufWritePre` event and will omit `format_on_save` entirely. The keymap will remain Conform's only configured formatting trigger and will lazy-load the plugin when invoked. `:ConformInfo` will not be configured as an independent lazy-load trigger.

## Preservation and Error Handling

The refactor will preserve all existing plugin configuration values and key mappings unless they are needed to meet the manual-only formatting requirement. Lazy.nvim will continue to load the same plugin set via its `plugins` import; a malformed module will be surfaced during startup through Lazy.nvim/Lua's normal error reporting.

## Validation

After restructuring:

1. Confirm every expected top-level plugin has exactly one module under `lua/plugins/`.
2. Confirm `lsp/` and the former grouped plugin modules are absent.
3. Use a headless Neovim startup to validate that the configuration parses and Lazy.nvim discovers the specs.
4. Verify that no `BufWritePre` or `format_on_save` configuration remains for Conform and that `<leader>cf` remains defined.
