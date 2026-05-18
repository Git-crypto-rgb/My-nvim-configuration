-- =======================================
-- 1. 加载 lazy.nvim (全自动插件管理器)
-- =======================================
local lazypath = vim.fn.stdpath("data") .. "\\lazy\\lazy.nvim"
if not vim.loop.fs_stat(lazypath) then  
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- =======================================
-- 2. 核心配置文件入口
-- =======================================
require("config.lazy")    -- 这一行会自动加载 plugins 文件夹里的所有内容！不用再一个个 require 了！
require("config.options") -- 加载你的快捷键和其他基础配置

-- =======================================
-- 3. 推荐基本设置
-- =======================================
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- =======================================
-- 4. 自定义命令：从模板创建 LaTeX 文件
-- =======================================
vim.g.tex_flavor = "latex"
vim.api.nvim_create_user_command('NewFromTemplate', function(opts)
    -- 获取当前目录
    local current_dir = vim.fn.expand('%:p:h')
    -- 新文件名（从参数获取）
    local newfile_name = opts.args .. '.tex'
    -- 完整目标路径
    local newfile_path = current_dir .. '\\' .. newfile_name
    -- 模板文件路径
    local template_path = 'D:\\Latexfile\\Templates\\article.tex'

    -- 检查模板文件是否存在
    if vim.fn.filereadable(template_path) == 0 then
        print("错误：模板文件 " .. template_path .. " 不存在或无法访问")
        return
    end

    -- 读取模板内容
    local template_content = vim.fn.readfile(template_path)
    
    -- 检查目标文件是否已存在
    if vim.fn.filereadable(newfile_path) == 1 then
        print("错误：文件 " .. newfile_path .. " 已存在，请选择其他文件名")
        return
    end

    -- 写入模板内容到新文件
    local success, error_msg = pcall(function()
        vim.fn.writefile(template_content, newfile_path)
    end)
    
    if success then
        -- 打开新文件
        vim.cmd('edit ' .. newfile_path)
        print("成功：已创建并打开 " .. newfile_path .. "，内容已从模板填充")
    else
        print("错误：无法创建文件，错误信息：" .. error_msg)
    end
end, {nargs=1})
