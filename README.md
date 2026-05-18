# 🚀 Hardcore Neovim Configuration for Mathematics & LaTeX

This is an optimized Neovim environment tailored for fast LaTeX typesetting and focused coding. Built on `lazy.nvim`, it features 
an absolute separation of concerns, high speed snippet expansion, and a distraction-free vaporwave aesthetic.

## 📂 Directory Structure

The configuration follows a strictly modular architecture. `lazy.nvim` automatically imports all configurations from the `plugins` directory.

```text
.
├── init.lua                 # Global entry point & custom commands (e.g., LaTeX templates)
├── lazy-lock.json           # Plugin version lockfile
├── lua/
│   ├── config/
│   │   ├── lazy.lua         # lazy.nvim initialization and path routing
│   │   └── options.lua      # Core Vim options (conceallevel, keymaps, spelling)
│   └── plugins/
│       ├── cmp.lua          # Autocompletion engine (forced load)
│       ├── colorscheme.lua  # UI Themes (Tokyonight, Catppuccin, Gruvbox)
│       ├── luasnip.lua      # Snippet engine core logic & keybinds (<C-f>, <C-b>)
│       ├── nvim-tree.lua    # File explorer settings
│       └── vimtex.lua       # LaTeX compiler (latexmk) and PDF viewer (Sioyek) settings
└── my-snippets/
    ├── Markdown.lua         # Snippets for expansion in Markdown 
    ├── python.lua           # Snippets for python 
    └── tex.lua              # Highly customized LaTeX math snippets database

🔌 Core Plugins & Usage
lazy.nvim: The backbone plugin manager. It dynamically loads everything in the lua/plugins/ directory.

nvim-cmp & LuaSnip: The ultimate autocomplete and snippet duo. Snippets are manually triggered (no autosnippets to prevent messy expansions). For example, typing mk + <Tab> expands to inline math $ $.

Navigation: Use <C-f> to jump forward through snippet nodes (e.g., from numerator to denominator) and <C-b> to jump backward.

vimtex: The holy grail for LaTeX in Vim. Configured to use latexmk for continuous compilation and Sioyek for PDF viewing with inverse search capabilities.

nvim-tree: A lightweight file explorer.

coloescheme: Provides a low-saturation, dreamlike Vaporwave aesthetic to reduce eye strain during long sessions of mathematical derivations.

⚙️ How to Add Custom Snippets
All LaTeX snippets are centralized in my-snippets/tex.lua. To add a new mathematical symbol or environment, simply add a new s(...) block within the single return { ... } table.

---

### 🇨🇳 中文版

```markdown
# 🚀 为数学与 LaTeX 打造的 Neovim 配置

这是一个 Neovim 配置文件。专为快速编写 LaTeX 以及无干扰沉浸式编码而生。基于 `lazy.nvim` 构建，拥有清晰架构、代码片段展开能力，以及梦幻般的低饱和度主题。

## 📂 底层架构与目录树

通过底层总闸，`lazy.nvim` 会自动吸纳并加载 `plugins` 文件夹下的所有配置。

```text
.
├── init.lua                 # 全局入口与自定义指令（如一键生成 LaTeX 模板）
├── lazy-lock.json           # 插件版本锁文件
├── lua/
│   ├── config/
│   │   ├── lazy.lua         # 插件管理器初始化与读取通道开关
│   │   └── options.lua      # 核心快捷键与基础设置（如拼写检查、隐藏等级）
│   └── plugins/
│       ├── cmp.lua          # 自动补全引擎（强制开机加载）
│       ├── colorscheme.lua  # 主题引擎（当前激活：Tokyonight）
│       ├── luasnip.lua      # 代码片段引擎逻辑与跳转键位绑定
│       ├── nvim-tree.lua    # 侧边栏文件树
│       └── vimtex.lua       # LaTeX 编译（latexmk）与阅读器（Sioyek）参数设定
└── my-snippets/
    ├── Markdown.lua         # 
    ├── python.lua           #  
    └── tex.lua              # 专属 LaTeX 数学公式菜谱（唯一数据源）
🔌 核心插件与极速工作流
lazy.nvim: 架构的主心骨。负责统筹全局，动态加载 lua/plugins/ 目录下的所有齿轮。

nvim-cmp & LuaSnip: 补全与片段展开的终极双子星。

使用逻辑：暂未使用自动展开。输入触发词（如 mk 或 int），按下 <Tab> 键确认展开。在复杂公式（如积分、分数或交换图）中，使用 <C-f> 光速跳跃到下一个输入点，使用 <C-b> 往回跳跃。

vimtex: LaTeX 极客的终极武器。

环境设定：绑定 latexmk 编译，并接入 Sioyek 阅读器，支持 PDF 反向跳转搜索（Inverse Search）。

nvim-tree: 轻量级侧边栏文件管理器。

colorscheme : 当前激活的 UI 色彩引擎。提供低饱和度、带有粉色晚霞般质感的梦幻色调，极大减轻长时间写作时的视觉疲劳。

⚙️ 如何扩展公式库
所有的 LaTeX 专属魔法都集中在 my-snippets/tex.lua 文件中。如需添加新的代数几何环境或自定义数论符号，只需在唯一的 return { ... } 列表中追加新的 s(...) 规则即可，系统将自动实现热重载。


---

