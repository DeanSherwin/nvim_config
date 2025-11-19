return {
{
  "hrsh7th/nvim-cmp",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",    -- LSP source for cmp
    "hrsh7th/cmp-buffer",      -- buffer words
    "hrsh7th/cmp-path",        -- filesystem paths
    "hrsh7th/cmp-cmdline",     -- command line completions
    "L3MON4D3/LuaSnip",        -- snippet engine (required by cmp)
    "saadparwaiz1/cmp_luasnip" -- snippet completions
  },
  config = function()
    local cmp = require("cmp")

    cmp.setup({
      completion = { completeopt = "menu,menuone,noinsert" },
      snippet = {
        expand = function(args)
          require("luasnip").lsp_expand(args.body)
        end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<CR>"] = cmp.mapping.confirm({ select = false }),
        ["<Tab>"] = cmp.mapping.select_next_item(),
        ["<S-Tab>"] = cmp.mapping.select_prev_item(),
        ["<C-e>"] = cmp.mapping.abort(),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
      }, {
        { name = "buffer" },
        { name = "path" },
      }),
    })
  end,
}
}
