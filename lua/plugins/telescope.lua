-- ~/.config/nvim/lua/plugins/telescope.lua
return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x", -- Use the stable branch
    dependencies = { 
      "nvim-lua/plenary.nvim",
      -- Add fzf native for better performance
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
        cond = function()
          return vim.fn.executable("make") == 1
        end,
      },
    },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")

      telescope.setup({
        defaults = {
          mappings = {
            i = {
              ["<C-u>"] = false,
              ["<C-d>"] = false,
            },
          },
        },
      })

      -- Enable telescope fzf native, if installed
      pcall(telescope.load_extension, "fzf")

      -- Your existing keybindings
      vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find Files" })
      vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live Grep" })
      vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find Buffers" })
      vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help Tags" })
      
      -- Additional useful telescope functions
      vim.keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "Find Recent Files" })
      vim.keymap.set("n", "<leader>fc", builtin.grep_string, { desc = "Find Current Word" })
      vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "Find Diagnostics" })
      
      -- Git related (works with your gitsigns plugin)
      vim.keymap.set("n", "<leader>gf", builtin.git_files, { desc = "Find Git Files" })
      vim.keymap.set("n", "<leader>gc", builtin.git_commits, { desc = "Git Commits" })
      vim.keymap.set("n", "<leader>gs", builtin.git_status, { desc = "Git Status" })
      
      -- LSP related functions (these will be available when LSP is active)
      vim.keymap.set("n", "<leader>lr", builtin.lsp_references, { desc = "LSP References" })
      vim.keymap.set("n", "<leader>ld", builtin.lsp_definitions, { desc = "LSP Definitions" })
      vim.keymap.set("n", "<leader>ls", builtin.lsp_document_symbols, { desc = "LSP Document Symbols" })
      vim.keymap.set("n", "<leader>lw", builtin.lsp_dynamic_workspace_symbols, { desc = "LSP Workspace Symbols" })
    end,
  },
}
