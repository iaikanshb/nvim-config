-- ~/.config/nvim/lua/plugins/ui.lua
return {
  -- Nvim-tree file explorer
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      -- Disable netrw which is the default file explorer
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1

      local nvimtree = require("nvim-tree")

      -- Custom on_attach function to add keymaps only when the tree is open
      local function on_attach(bufnr)
        local api = require("nvim-tree.api")

        local function opts(desc)
          return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
        end

        -- Default mappings are disabled so we can set our own
        api.config.mappings.default_on_attach(bufnr)

        -- Custom keymaps for opening files
        vim.keymap.set("n", "t", api.node.open.tab, opts("Open in New Tab"))
        vim.keymap.set("n", "s", api.node.open.horizontal, opts("Open in Horizontal Split"))
        vim.keymap.set("n", "v", api.node.open.vertical, opts("Open in Vertical Split"))
      end

      nvimtree.setup({
        -- This function will run every time nvim-tree is attached to a buffer
        on_attach = on_attach,
        -- Configuration for how files are opened
        actions = {
          open_file = {
            -- Quits nvim-tree on opening a file
            quit_on_open = true,
          },
        },
        -- Configuration for the view
        view = {
          width = 30,
        },
        -- Hide dotfiles and gitignored files
        filters = {
          dotfiles = true,
        },
      })

      -- YOUR CUSTOM KEYMAP: Shift + N to toggle NvimTree
      vim.keymap.set("n", "<S-n>", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle NvimTree" })
    end,
  },

  -- Devicons for file icons
  {
    "nvim-tree/nvim-web-devicons",
  },
}

