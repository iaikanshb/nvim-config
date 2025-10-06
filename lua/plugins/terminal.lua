-- ~/.config/nvim/lua/plugins/terminal.lua
return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 20,
        open_mapping = [[<c-\>]], -- A keymap that is unlikely to be used
        hide_numbers = true,
        shade_filetypes = {},
        shade_terminals = true,
        shading_factor = 2,
        start_in_insert = true,
        insert_mappings = true,
        persist_size = true,
        direction = "float",
        close_on_exit = true,
        shell =  vim.o.shell, 
        float_opts = {
          border = "curved",
          winblend = 0,
          highlights = {
            border = "Normal",
            background = "Normal",
          },
        },
      })

      -- Function to set keymaps specifically for terminal mode
      function _G.set_terminal_keymaps()
        -- Use <esc> to exit terminal mode
        vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
      end

      -- Run the function when a terminal opens
      vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")

      -- YOUR CUSTOM KEYMAP: Alt + h to toggle the terminal
      -- In Lua/Vimscript, Alt is represented by 'M' for Meta
      vim.keymap.set({"n", "t"}, "<M-h>", "<cmd>ToggleTerm<cr>", { desc = "Toggle Terminal" })
    end,
  },
}

