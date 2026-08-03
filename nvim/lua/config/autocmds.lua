local aug = function(n) return vim.api.nvim_create_augroup("tt_" .. n, { clear = true }) end

vim.api.nvim_create_autocmd("TextYankPost", {
  group = aug("yank"),
  callback = function() vim.hl.on_yank() end,
})

vim.api.nvim_create_autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = aug("checktime"),
  command = "checktime",   -- picks up files an AI agent edited outside nvim
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = aug("trailing"),
  callback = function()
    if vim.bo.filetype == "diff" or vim.bo.filetype == "markdown" then return end
    local v = vim.fn.winsaveview()
    vim.cmd([[%s/\s\+$//e]])
    vim.fn.winrestview(v)
  end,
})

-- BitBake / Yocto recipes
vim.filetype.add({ extension = { bb = "sh", bbappend = "sh", bbclass = "sh", inc = "sh" } })

