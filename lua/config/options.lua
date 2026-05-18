-- lua/options.lua

-- 基本设置
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.spell = true           -- 检查拼写
vim.opt.spelllang = { "en_us" }
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.wrap = false
vim.opt.conceallevel = 1

vim.o.conceallevel = 1
vim.g.tex_conceal = "abdmg"
-- 让 Conceal 不影响高亮
vim.cmd([[highlight Conceal ctermbg=none]])

-- 快捷键：自动修复拼写错误
vim.keymap.set("i", "<C-l>", "<c-g>u<Esc>[s1z=`]a<c-g>u", { desc = "Fix last spelling error" })

