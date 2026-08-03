return {
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = { style = "night" },
        config = function(_, opts)
            require("tokyonight").setup(opts)
            vim.cmd.colorscheme("tokyonight-night")
        end,
    },

    { "nvim-tree/nvim-web-devicons", lazy = true },

    {
        "akinsho/bufferline.nvim",
        event = "VeryLazy",
        keys = {
            { "<leader>bc", "<cmd>bdelete<CR>",               desc = "Close buffer" },
            { "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other buffers" },
        },
        opts = {
            options = {
                show_buffer_close_icons = true,
                show_close_icon = true,
                separator_style = "thin",
            },
        },
    },

    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        opts = { options = { theme = "tokyonight", globalstatus = true, section_separators = "", component_separators = "" } },
    },

    {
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
    },

    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" },
        cmd = "Neotree",
        keys = { { "<leader>e", "<cmd>Neotree toggle<CR>", desc = "File explorer" } },
        opts = {
            window = { position = "left", width = 32 },
            filesystem = {
                follow_current_file = { enabled = true },
                filtered_items = { hide_dotfiles = false, hide_gitignored = true },
            },
        },
    },

    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        event = "BufReadPost",
        opts = { indent = { char = "│" }, scope = { enabled = false } },
    },

    {
        "psliwka/vim-smoothie",
        -- Load before use so the plugin can install its built-in scroll mappings.
        event = "VeryLazy",
        init = function()
            vim.g.smoothie_update_interval = 20 -- Refresh rate in ms (lower = smoother)
            vim.g.smoothie_speed_constant_factor = 10
        end,
        config = function()
            -- config/keymaps.lua maps these before Smoothie loads.  Reclaim them
            -- here so they use Smoothie's animated commands instead of scrolling
            -- immediately and then centering the cursor.
            vim.keymap.set({ "n", "x" }, "<C-d>", "<Plug>(SmoothieDownwards)", { remap = true, silent = true })
            vim.keymap.set({ "n", "x" }, "<C-u>", "<Plug>(SmoothieUpwards)", { remap = true, silent = true })
        end,
    },
}
