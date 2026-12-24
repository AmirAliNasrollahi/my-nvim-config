vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.opt.number = true
-- change between tabs
vim.keymap.set('n', '<A-p>', '<Cmd>BufferPrevious<CR>')
vim.keymap.set('n', '<A-n>', '<Cmd>BufferNext<CR>')
vim.keymap.set('n', '<A-1>', '<Cmd>BufferGoto 1<CR>')
vim.keymap.set('n', '<A-2>', '<Cmd>BufferGoto 2<CR>')
-- close tab
vim.keymap.set('n', '<A-c>', '<Cmd>BufferClose<CR>')
