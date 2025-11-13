vim.g.mapleader = " "

-- move
vim.keymap.set("n", "<leader>n", ":nohlsearch<CR>", { silent = true })
vim.keymap.set("n", "<C-i>", "<C-i>")
vim.keymap.set("n", "Q", "<cmd>q<CR>")
vim.keymap.set("n", "<leader>sl", "<cmd>term sl -w<CR>")
vim.keymap.set("n", "<leader>la", "<cmd>lua vim.lsp.buf.format()<CR>")
vim.keymap.set("n", "<C-h>", "^")
vim.keymap.set("n", "<C-l>", "$")
vim.keymap.set("v", "<C-l>", "$")
vim.keymap.set("v", "<C-h>", "$")
vim.keymap.set("v", "<C-j>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<C-k>", ":m '<-2<CR>gv=gv")

-- cmdline
vim.cmd([[
cnoremap <C-A> <Home>
cnoremap <C-F> <Right>
cnoremap <C-B> <Left>
cnoremap <A-B> <S-Right>
cnoremap <A-B> <S-left>
]])

vim.cmd([[nnoremap <leader>a magg=G`a]])


vim.cmd("cnoreabbrev t ToggleTerm")
vim.cmd("cnoreabbrev d Oil")
