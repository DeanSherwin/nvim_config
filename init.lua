require("config.lazy")
require("config.keymaps")
require("config.treesitter")
require("config.neo-tree")
require("config.lualine")

vim.cmd.colorscheme "catppuccin"
vim.opt.number = true

-- show warning and errors inline (ie. lsp errors)
vim.diagnostic.config({ virtual_text = true })

vim.opt.expandtab = true     -- Use spaces instead of tabs
vim.opt.shiftwidth = 2       -- Indent width
vim.opt.tabstop = 2          -- Number of spaces a <Tab> counts for
vim.opt.softtabstop = 2      -- Number of spaces when pressing <Tab>



