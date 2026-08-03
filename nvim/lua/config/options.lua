o = vim.opt

o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.cursorline = true
o.scrolloff = 6
o.wrap = false
o.termguicolors = true

o.expandtab = true
o.tabstop = 4
o.shiftwidth = 4
o.smartindent = true

o.ignorecase = true
o.smartcase = true
o.inccommand = "split"
o.hlsearch = false

o.splitright = true
o.splitbelow = true
o.updatetime = 250
o.timeoutlen = 400
o.mouse = "a"
o.confirm = true

o.list = true
o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Persistent undo, keyed per host so a shared NFS $HOME doesn't collide
o.undofile = true
local host = vim.loop.os_gethostname() or "unknown"
local undodir = vim.fn.stdpath("state") .. "/undo/" .. host
vim.fn.mkdir(undodir, "p")
o.undodir = undodir

-- Clipboard: OSC52 over SSH, system clipboard locally
if vim.env.SSH_TTY then
  o.clipboard = ""
  vim.g.clipboard = {
    name = "OSC52",
    copy = { ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
             ["*"] = require("vim.ui.clipboard.osc52").copy("*") },
    paste = { ["+"] = function() return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") } end,
              ["*"] = function() return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") } end },
  }
else
  vim.schedule(function() o.clipboard = "unnamedplus" end)
end

