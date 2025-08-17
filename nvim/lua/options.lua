local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true
opt.autoindent = true
opt.cursorline = true
opt.hidden = true
opt.scrolloff = 8
opt.signcolumn = "yes"
opt.termguicolors = true
opt.mouse = ""
opt.completeopt = { "menuone", "noinsert", "noselect" }
opt.clipboard:append("unnamedplus")


vim.g.mapleader = "\t"
vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "Show diagnostic", silent = true })
vim.keymap.set("n", "<leader>f", function()
    vim.lsp.buf.format({ async = true })
end, { desc = "Форматировать файл" })
vim.filetype.add({
    pattern = { [".*/hypr/.*%.conf"] = "hyprlang" },
})
