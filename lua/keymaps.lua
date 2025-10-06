-- ~/.config/nvim/lua/keymaps.lua

local keymap = vim.keymap.set

-- Set keymaps in normal mode
-- For more information, see :help vim.keymap.set()
--
-- General navigation and window management
keymap("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
-- Close current buffer
keymap("n", "<leader>c", "<cmd>bdelete<CR>", { desc = "Close current buffer" })
-- Clear search highlighting
keymap("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlight" })
vim.api.nvim_create_user_command('JdtlsClearCache', function()
  vim.fn.system('rm -rf ~/.local/share/eclipse/')
  vim.fn.system('rm -rf ~/.cache/nvim/jdtls-workspace/')
  print("jdtls cache cleared!")
end, { desc = 'Clear jdtls workspace cache' })
-- Add this to keymaps.lua for global diagnostic keymaps
keymap("n", "<leader>e", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
keymap("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic" })
keymap("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next diagnostic" })
keymap("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

