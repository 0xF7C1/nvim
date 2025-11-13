vim.opt.relativenumber = true
vim.opt.number = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.list = true
vim.opt.listchars = { tab = '▎-', trail = '·' }

vim.opt.colorcolumn = "80"

vim.opt.wrap = false

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.cursorline = true
vim.opt.cursorcolumn = false


vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.termguicolors = true

vim.opt.undofile = true
vim.opt.undodir = "/home/q/.cache/nvim/undo/"

-- netrw
-- vim.g.netrw_banner = 0
-- vim.g.netrw_liststyle = 3
-- vim.g.netrw_altv = 0
-- vim.g.netrw_winsize = 16
-- vim.g.netrw_keepdir = 0
-- vim.g.netrw_hide = 0
-- vim.g.netrw_list_hide = [[\(^\|\s\s\)\zs\.\S\+]]

vim.api.nvim_create_autocmd({"BufWrite"}, {
  command = "mkview",
})

vim.api.nvim_create_autocmd({"BufRead"}, {
  command = "silent! loadview",
})

vim.opt.clipboard:append("unnamedplus")
vim.opt.clipboard = 'unnamedplus' -- 同步系统剪贴板 (*)
vim.opt.signcolumn = "yes"
