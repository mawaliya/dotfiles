-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Stop horizontal scroll from trackpad
vim.opt.mousescroll = "ver:1,hor:0"
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.opt.winbar = "%=%m %f"

-- NEW LUA LAZY VIM 16.XX
vim.g.lazyvim_lua_lsp = "emmylua_ls"

