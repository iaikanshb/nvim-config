-- ~/.config/nvim/lua/options.lua

-- Set universal clipboard (requires xclip or wl-clipboard on Linux)
vim.opt.clipboard = "unnamedplus"

-- UI settings
vim.opt.number = true         -- Show line numbers
vim.opt.relativenumber = true -- Show relative line numbers
vim.opt.cursorline = true     -- Highlight the current line

-- Indentation settings
vim.opt.tabstop = 4        -- Number of spaces a <Tab> in the file counts for
vim.opt.shiftwidth = 4     -- Number of spaces to use for each step of (auto)indent
vim.opt.expandtab = true   -- Use spaces instead of tabs
vim.opt.autoindent = true  -- Copy indent from current line when starting a new line

-- Search settings
vim.opt.hlsearch = true    -- Highlight all matches on search
vim.opt.incsearch = true   -- Show search results as you type
vim.opt.ignorecase = true  -- Ignore case in search patterns
vim.opt.smartcase = true   -- Override ignorecase if search pattern contains uppercase letters

-- Other settings
vim.opt.wrap = false           -- Do not wrap lines
vim.opt.scrolloff = 8          -- Keep 8 lines of context around the cursor
vim.opt.updatetime = 50        -- Faster completion (recommended for plugins)
vim.opt.undofile = true        -- Enable persistent undo

