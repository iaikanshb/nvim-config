-- ~/.config/nvim/lua/plugins/treesitter.lua
return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- The build command is important for installing parsers
    build = ":TSUpdate", 
    config = function()
      local configs = require("nvim-treesitter.configs")

      configs.setup({
        -- A list of parser names, or "all"
        -- These will be automatically installed
        ensure_installed = { "c", "cpp", "java", "lua", "vim", "vimdoc", "query" },

        -- Install parsers synchronously (only applied to `ensure_installed`)
        sync_install = false,

        -- Automatically install missing parsers when entering a buffer
        auto_install = true,

        -- The main feature of Treesitter, syntax highlighting
        highlight = {
          enable = true,
        },

        -- Treesitter-based indentation
        indent = {
          enable = true,
        },
      })
      
      -- Your custom keybind to update Treesitter parsers
      vim.keymap.set("n", "<leader>tU", "<cmd>TSUpdate<cr>", { desc = "Update Treesitter Parsers" })
    end,
  },
}
