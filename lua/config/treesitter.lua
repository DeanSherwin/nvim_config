require("nvim-treesitter.configs").setup({
  ensure_installed = { "lua", "vim", "python", "javascript", "html", "css", "typescript", "tsx", "c", "cpp", "yaml", "markdown", "json" },
  highlight = { enable = true },
  indent = { enable = true },
  autotag = { enable = true },
})
