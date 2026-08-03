return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")

		ts.setup({
			-- install_dir = vim.fn.stdpath("data") .. "/site",
		})

		local parsers = {
			"c",
			"cpp",
			"python",
			"lua",
			"luadoc",
			"bash",
			"make",
			"cmake",
			"yaml",
			"json",
			"toml",
			"markdown",
			"markdown_inline",
			"diff",
			"git_rebase",
			"gitcommit",
			"vim",
			"vimdoc",
			"devicetree",
            "odin",
		}

		-- only installs what's missing; no-op on subsequent starts
		local installed = ts.get_installed()
		local missing = vim.tbl_filter(function(p)
			return not vim.tbl_contains(installed, p)
		end, parsers)
		if #missing > 0 then
			ts.install(missing)
		end

		-- highlight + indent, per buffer
		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
				if not lang or not vim.tbl_contains(ts.get_installed(), lang) then
					return
				end
				pcall(vim.treesitter.start, args.buf)
				vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}
