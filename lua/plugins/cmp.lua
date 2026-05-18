-- cmp.lua
-- lua/plugins/cmp.lua
return {
  "hrsh7th/nvim-cmp",
  lazy = false, -- 【改这里】：强制开机加载，绝不休眠！
  dependencies = {
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-nvim-lsp",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
    "rafamadriz/friendly-snippets",
    "kdheepak/cmp-latex-symbols",
  },  
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    -- 追踪器：只要弹出来，说明通道彻底打通了！
    vim.notify("🚨 警报：完美的 cmp.lua 终于被加载了！", vim.log.levels.WARN)

    cmp.setup({
      snippet = {
        expand = function(args) luasnip.lsp_expand(args.body) end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<CR>"] = cmp.mapping.confirm({ select = false }),
        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then cmp.select_next_item() else fallback() end
        end, { "i", "s" }),
        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then cmp.select_prev_item() else fallback() end
        end, { "i", "s" }),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
        { name = "latex_symbols" },
      }, {
        { name = "buffer" },
        { name = "path" },
      })
    })
  end
}
