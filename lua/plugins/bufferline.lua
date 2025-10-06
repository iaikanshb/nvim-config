-- ~/.config/nvim/lua/plugins/bufferline.lua
return {
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = function()
      require("bufferline").setup({
        options = {
          -- Enable mouse clicking on tabs
          offsets = { { filetype = "NvimTree", text = "", padding = 1 } },
        },
      })
    end,
  },
}
