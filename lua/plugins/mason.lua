return {
  {
    "mason-org/mason.nvim",
    opts = {}
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
	      "html",
	      "cssls",
	      "ts_ls",        -- TypeScript (replaces tsserver)
	      "jsonls",
	      "yamlls",
	      "clangd",       -- C / C++
	      "jdtls",        -- Java
	      "sqls",         -- SQL
	      "marksman",     -- Markdown
	      "bashls",
	      "lua_ls",
      }
    },
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
    },
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")

      -- use ruff-lsp for Python. No need to install above as the lsp is included with ruff from pypi
      vim.lsp.config('ruff', {
	init_options = {
          settings = {
	    -- Ruff language server settings go here
          }
        }
      })
      vim.lsp.enable('ruff')

    vim.lsp.config('html', {
	init_options = {
	    configurationSection = { "html", "css", "javascript" },
	    embeddedLanguages = {
		css = true,
		javascript = true,
	    },
	    provideFormatter = true,
	},
    })
      vim.lsp.enable('html')

      vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
      vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
      vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {})
    end
  }
}
