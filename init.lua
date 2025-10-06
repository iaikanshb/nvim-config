-- ~/.config/nvim/init.lua

-- Set <space> as the leader key
-- This must be set before plugins are loaded
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.termguicolors = true
-- Bootstrap lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end

-- Add lazy.nvim to the runtime path
vim.opt.rtp:prepend(lazypath) -- <<< THIS LINE IS ESSENTIAL

-- Load general options and keymaps
require("options")
require("keymaps")

-- Setup lazy.nvim to load all plugin files from the `lua/plugins` directory
require("lazy").setup("plugins")
vim.o.background = 'light'
vim.opt.sidescrolloff = 20
