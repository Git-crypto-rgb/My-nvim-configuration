-- lua/plugins/luasnip.lua
return {
  "L3MON4D3/LuaSnip",
  lazy = false, -- 强制开机加载，绝不休眠
  config = function()
    local ls = require("luasnip")
    
    ls.setup({
      history = true,
      update_events = "TextChanged,TextChangedI",
      enable_autosnippets = false, -- 【坚决服从】：绝对不开启自动展开！
    })

    -- 告诉 LuaSnip 去这个文件夹里找你的专属菜谱！
    require("luasnip.loaders.from_lua").load({
      paths = { vim.fn.stdpath("config") .. "/my-snippets" }
    })
    
    -- 加载常用的基础补全（你之前文件里有的，给你保留）
    require("luasnip.loaders.from_vscode").lazy_load()

    -- 【原样奉还】往前跳 (Ctrl + f)
    vim.keymap.set({"i", "s"}, "<C-f>", function()
      if ls.expand_or_jumpable() then
        ls.expand_or_jump()
      end
    end, { silent = true })

    -- 【原样奉还】往后跳 (Ctrl + b)
    vim.keymap.set({"i", "s"}, "<C-b>", function()
      if ls.jumpable(-1) then
        ls.jump(-1)
      end
    end, { silent = true })
  end
}
