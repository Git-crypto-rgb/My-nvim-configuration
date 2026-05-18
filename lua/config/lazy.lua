-- lazy.lua
-- lua/config/lazy.lua
-- 这才是真正能读取 plugins 文件夹的终极写法！
require("lazy").setup({
  spec = {
    { import = "plugins" }, -- 告诉系统：去 plugins 文件夹里找所有的配置！
  },
})
