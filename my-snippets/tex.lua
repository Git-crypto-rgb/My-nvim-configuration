local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local t = ls.text_node
local fmta = require("luasnip.extras.fmt").fmta

-- ==========================================
-- 【核心黑魔法 1：环境检测（双重保险加强版）】
-- ==========================================
local in_mathzone = function()
  -- 第一重保险：VimTeX 的官方引擎（负责精准处理 equation, align 等大型闭合区块）
  if vim.fn['vimtex#syntax#in_mathzone']() == 1 then
    return true
  end

  -- 第二重保险：专门针对你“只敲了一个 $ 还没闭合”的极限手速场景
  -- 瞬间抓取当前光标所在行的前半部分文字
  local line = vim.api.nvim_get_current_line()
  local col = vim.api.nvim_win_get_cursor(0)[2]
  local text_before_cursor = string.sub(line, 1, col)

  -- 统计光标前出现的 $ 符号数量
  local _, count = string.gsub(text_before_cursor, "%$", "")
  -- 如果出现了奇数个 $，说明你刚刚敲下了一个开启符号
  if count % 2 == 1 then
    return true
  end

  return false
end

-- ==========================================
-- 【核心黑魔法 2：自定义数学专属触发器 ms】
-- ==========================================
-- 捏一个名叫 ms (math snippet) 的新包装函数。
-- 它自带两层物理隔离：
-- condition: 不在数学环境中，按烂 Tab 键也不会触发展开。
-- show_condition: 不在数学环境中，连补全提示菜单都不会进，彻底清净。
local ms = function(trig, node)
  return s(
    { trig = trig, condition = in_mathzone, show_condition = in_mathzone },
    node
  )
end

return {
  -- ==========================================
  -- 【你的基础数学缩写】
  -- ==========================================
  ms("end", fmta("\\mathrm{End}(<>)", { i(1, "E") })),

  -- ==========================================
  -- 【环境与区块】
  -- ==========================================
  s("fig", fmta(
    [[
    \begin{figure}[H]
    \centering
    \includegraphics[width=0.8\textwidth]{<>}
    \caption{<>}
    \label{fig:<>}
    \end{figure}
    ]],
    { i(1, "image_name"), i(2, "caption_text"), i(3, "label_name") }
  )),  
  s("tikzcd", fmta(
    "\\begin{tikzcd}\n\t<>\n\\end{tikzcd}",
    { i(1) }
  )),
  s("defi", fmta(
    "\\begin{defi}{<>}{<>}\n\t<>\n\\end{defi}\n\t<>",
    { i(1), i(2), i(3), i(0) }
  )),

  s("thm", fmta(
    "\\begin{thm}{<>}{<>}\n\t<>\n\\end{thm}\n\t<>",
    { i(1), i(2), i(3), i(0) }
  )),
  s("cor", fmta(
    "\\begin{cor}{<>}{<>}\n\t<>\n\\end{cor}\n\t<>",
    { i(1), i(2), i(3), i(0) }
  )),
  s("prop", fmta(
    "\\begin{prop}{<>}{<>}\n\t<>\n\\end{prop}\n\t<>",
    { i(1), i(2), i(3), i(0) }
  )),
  s("align", fmta(
  "\\begin{align}\n\t<>\n\\end{align}\n\t<>",
  { i(1), i(0) }
  )),
  s("eq", fmta(
    [[\\begin{equation} 
    \\label{eq:<>}
    <>
    \\end{equation} 
    <>]],
    { i(1), i(2), i(0) }
  )),
  s("cases", fmta(
  "\\begin{cases}<>\\end{cases}<>",
  { i(1), i(0) }
  )),
  s("align*", fmta(
    "\\begin{align*}\n\t<>\n\\end{align*}\n\t<>",
    { i(1), i(0) }
  )),
  s("proof", fmta(
    "\\begin{proof}\n\t<>\n\\end{proof}\n\t<>",
    { i(1), i(0) }
  )),
  s("rmk", fmta(
    "\\begin{remark}\n\t<>\n\\end{remark}\n\t<>",
    { i(1), i(0) }
  )),

  -- ==========================================
  -- 【括号与环境配对】
  -- ==========================================
  s("(", fmta("(<>)<>", { i(1), i(0) })),
  s("[", fmta("[<>]<>", { i(1), i(0) })),
  s("{", fmta("\\{<>\\}<>", { i(1), i(0) })),
  -- 动态缩放括号 (Left-Right)
  ms("lr(", fmta("\\left( <> \\right)<>", { i(1), i(0) })),
  ms("lr[", fmta("\\left[ <> \\right]<>", { i(1), i(0) })),
  ms("lr{", fmta("\\left\\{ <> \\right\\}<>", { i(1), i(0) })),
  -- 尖括号 (内积、生成子、群表示常用)
  s("lra", fmta("\\langle <> \\rangle<>", { i(1), i(0) })), 
  -- 纯大括号 (不带反斜杠，常用于强制分组或脚本)
  s("{}", fmta("{<>}<>", { i(1), i(0) })),
  -- ==========================================
  -- 【绝对核心：美元符号】
  -- ==========================================
  s("mk", fmta("$<>$<>", { i(1), i(0) })),   -- 行内公式
  s("dm", fmta("$$<>$$<>", { i(1), i(0) })), -- 行间公式

  -- ==========================================
  -- 【纯文本逻辑与数学符号】
  -- ==========================================
  ms("->", t("\\rightarrow ")),
  ms("=>", t("\\Rightarrow ")),
  -- 进阶箭头
  ms("<->", t("\\leftrightarrow ")),
  ms("<=>", t("\\Leftrightarrow ")),
  ms("->>", t("\\twoheadrightarrow ")),
  ms("hk", t("\\hookrightarrow ")),   
  ms("mpt", t("\\mapsto ")),         
  
  -- 波浪号 (Tilde)
  ms("td", fmta("\\tilde{<>}<>", { i(1), i(0) })),
  ms("wtd", fmta("\\widetilde{<>}<>", { i(1), i(0) })), -- 宽波浪号，覆盖多个字母时极其好用
  s("ift", t("\\infty ")),
  s("1", t("\\forall ")), 
  s("2", t("\\exists ")),

  --  
  ms("rm", fmta("\\mathrm{<>}<>", 
    { i(1), i(0) }
  )),
  ms("bb", fmta("\\mathbb{<>}<>", 
    { i(1), i(0) }
  )),
  s("sf", fmta("\\mathsf{<>}<>", 
    { i(1), i(0) }
  )),
  s("cal", fmta("\\mathcal{<>}<>", 
    { i(1), i(0) }
  )),
  s("fr", fmta("\\mathfrak{<>}<>", 
    { i(1), i(0) }
  )),
  s("scr", fmta("\\mathscr{<>}<>", 
    { i(1), i(0) }
  )),
  s("ds", fmta("\\mathds{<>}<>", 
    { i(1), i(0) }
  )),
  s("bf", fmta("\\mathbf{<>}<>", 
    { i(1), i(0) }
  )),
  s("tt", fmta("\\text{<>}<>", 
    { i(1), i(0) }
  )),
  s("tbf", fmta("\\textbf{<>}<>", 
    { i(1), i(0) }
  )),
  s("rel", fmta("\\stackrel{<>}{<>}<>", 
    { i(1), i(2), i(0) }
  )),
  s("ol", fmta("\\overline{<>}<>", 
    { i(1), i(0) }
  )),
   s("ul", fmta("\\underline{<>}<>", 
    { i(1), i(0) }
  )),
   

  -- ==========================================
  -- 【基础数学集合与映射】
  -- ==========================================
  ms("R", t("\\mathbb{R}")),
  ms("C", t("\\mathbb{C}")),
  ms("Z", t("\\mathbb{Z}")),
  ms("N", t("\\mathbb{N}")),
  ms("Q", t("\\mathbb{Q}")),
  ms("ker", t("\\mathrm{ker}")),
  ms("im", t("\\mathrm{im}")),
  ms("cok", t("\\mathrm{coker}")),
  ms("id", t("\\mathrm{id}")),

  -- ==========================================
  -- 【基础抽象代数 (Abstract Algebra)】
  -- ==========================================
  ms("ch", t("\\mathrm{char}")),
  ms("ord", t("\\mathrm{ord}")),
  ms("Orb", t("\\mathrm{Orb}")),
  ms("Stab", t("\\mathrm{Stab}")),

  -- ==========================================
  -- 【数论 (Number Theory)】
  -- ==========================================
  ms("bmu", t("\\boldsymbol{\\mu}")),
  ms("pru", t("\\boldsymbol{\\mu}^{\\mathrm{prim}}")),

  -- ==========================================
  -- 【几何群论 (Geometric Group Theory)】
  -- ==========================================
  ms("PSL", t("\\mathrm{PSL}")),
  ms("PGL", t("\\mathrm{PGL}")),

  -- ==========================================
  -- 【表示论 (Representation Theory)】
  -- ==========================================
  ms("Ind", t("\\mathrm{Ind}")),
  ms("Res", t("\\mathrm{Res}")),

  -- ==========================================
  -- 【交换代数 (Commutative Algebra)】
  -- ==========================================
  ms("gr", t("\\mathrm{gr}")),

  -- ==========================================
  -- 【同调代数 (Homological Algebra)】
  -- ==========================================
  ms("Hom", t("\\mathrm{Hom}")),
  ms("End", t("\\mathrm{End}")),
  ms("Aut", t("\\mathrm{Aut}")),
  ms("Tor", t("\\mathrm{Tor}")),
  ms("Ext", t("\\mathrm{Ext}")),
  ms("Out", t("\\mathrm{Out}")),
  ms("Inn", t("\\mathrm{Inn}")),

  -- ==========================================
  -- 【伽罗瓦理论与代数数论 (Galois Theory & ANT)】
  -- ==========================================
  ms("Gal", t("\\mathrm{Gal}")),
  ms("op", t("\\mathrm{op}")),
  ms("Nm", t("\\mathrm{Nm}")),
  ms("Tr", t("\\mathrm{Tr}")),
  ms("Frac", t("\\mathrm{Frac}")),
  ms("Cl", t("\\mathrm{Cl}")),
  ms("pp", t("\\mathfrak{P}")),
  ms("Frob", t("\\mathrm{Frob}")),
  ms("ur", t("\\mathrm{ur}")),

  -- ==========================================
  -- 【代数几何 (Algebraic Geometry)】
  -- ==========================================
  ms("A", t("\\mathbb{A}")),
  ms("P", t("\\mathbb{P}")),
  ms("Pic", t("\\mathrm{Pic}")),
  ms("Div", t("\\mathrm{Div}")),
  ms("PDiv", t("\\mathrm{PDiv}")),
  ms("CH", t("\\mathrm{CH}")),
  ms("Spec", t("\\mathrm{Spec}")),
  ms("Proj", t("\\mathrm{Proj}")),
  ms("Bl", t("\\mathrm{Bl}")),
  ms("Os", t("\\mathcal{O}")),
  ms("p", t("\\mathfrak{p}")),
  ms("q", t("\\mathfrak{q}")),
  ms("m", t("\\mathfrak{m}")),
  ms("Germ", t("\\mathrm{Germ}")),
  ms("res", t("\\mathrm{res}")),
  ms("L", t("\\mathcal{L}")), 
  ms("Gr", t("\\mathrm{Gr}")), 

  -- ==========================================
  -- 【算术几何与椭圆曲线 (Arithmetic & Elliptic Curves)】
  -- ==========================================
  ms("tors", t("\\mathrm{tors}")),
  ms("ns", t("\\mathrm{ns}")),

  -- ==========================================
  -- 【流形与李群 (Manifolds & Lie Groups)】
  -- ==========================================
  ms("dR", t("\\mathrm{dR}")),
  ms("GL", t("\\mathrm{GL}")),
  ms("SL", t("\\mathrm{SL}")),
  ms("U", t("\\mathrm{U}")),
  ms("SU", t("\\mathrm{SU}")),
  ms("Or", t("\\mathrm{O}")),
  ms("SO", t("\\mathrm{SO}")),
  ms("Sp", t("\\mathrm{Sp}")),
  ms("exp", t("\\mathrm{exp}")),
  ms("log", t("\\mathrm{log}")),

  -- ==========================================
  -- 【范畴论 (Categorical Stuff)】
  -- ==========================================
  ms("Set", t("\\mathbf{Set}")),
  ms("Gp", t("\\mathbf{Gp}")),
  ms("Top", t("\\mathbf{Top}")),
  ms("Comp", t("\\mathbf{Comp}")),
  ms("pTop", t("\\mathbf{Top}_*")),
  ms("hTop", t("\\mathbf{hTop}")),
  ms("AbGp", t("\\mathbf{AbGp}")),
  ms("TopGp", t("\\mathbf{TopGp}")),
  ms("Ring", t("\\mathbf{Ring}")),
  ms("CRing", t("\\mathbf{CRing}")),
  ms("Rng", t("\\mathbf{Rng}")),
  ms("Fld", t("\\mathbf{Fld}")),
  ms("fdVect", t("\\mathbf{fdVect}")),
  ms("Vect", t("\\mathbf{Vect}")),
  ms("VectK", t("\\mathbf{Vect}_\\mathbb{K}")),
  ms("Mod", t("\\mathbf{Mod}")),
  ms("RMod", t("_\\mathbf{R}\\mathbf{Mod}")),
  ms("pDiff", t("\\mathbf{Diff}_*")),
  ms("Diff", t("\\mathbf{Diff}")),
  ms("Sh", t("\\mathbf{Sh}")),
  ms("Sch", t("\\mathbf{Sch}")),
  ms("AffSch", t("\\mathbf{AffSch}")),
  ms("Var", t("\\mathbf{Var}")),
  ms("FldExt", t("\\mathbf{FldExt}")),
  ms("EC", t("\\mathbf{EC}")),
  ms("AbVar", t("\\mathbf{AbVar}")),
  ms("AlgGp", t("\\mathbf{AlgGp}")),
  ms("GpSch", t("\\mathbf{GpSch}")),
  ms("Rep", t("\\mathbf{Rep}")),
  ms("Ob", t("\\mathrm{Ob}")),
  ms("Mor", t("\\mathrm{Mor}")),

  -- ==========================================
  -- 【概率论 (Probability)】
  -- ==========================================
  ms("E", t("\\mathbb{E}")),
  ms("Vari", t("\\mathrm{Var}")),
 


  ms("qq", t("\\mathrm{Q}_q")), 
  ms("Qq", t("\\overline{\\mathrm{Q}_q}")), 
  ms("fq", t("\\mathbb{F}_q")),
  ms("Fq", t("\\overline{\\mathbb{F}_q}")), 
  ms("Eqq", t("\\mathrm{E}(\\mathrm{Q}_q)")), 
  ms("EQq", t("\\mathrm{E}(\\overline{\\mathrm{Q}_q})")), 


  

  -- ==========================================
  -- 【排版公式】
  -- ==========================================
  s({trig = "ff", snippetType="snippet"}, 
       fmta("\\frac{<>}{<>}<>", 
       { i(1), i(2), i(0) }) 
    ),
  s({trig = "dv", snippetType="snippet"}, fmta("\\frac{\\mathrm{d} <>}{\\mathrm{d}<>}<>", { i(2), i(1), i(0) })),
  s({trig = "sum", snippetType="snippet"}, fmta("\\sum_{<>}^{<>} <>", { i(1, "i=1"), i(2, "\\infty"), i(0) })),
  s("int", fmta("\\int_{<>}^{<>} <> \\, d<>", { i(1, "a"), i(2, "b"), i(4), i(3, "x") })),
  s({trig = "EE", snippetType="snippet"}, fmta("\\mathbb{E}\\left[ <> \\right]<>", { i(1), i(0) })),
  s({trig = "PP", snippetType="snippet"}, fmta("\\mathbb{P}^{<>}<>", { i(1, "n"), i(0) })), 

  -- ========================================== 
  -- 引用 
  -- ==========================================
  s("ref", fmta("\\ref{<>:<>}<>", 
    { i(1), i(2), i(0) }
  )),
  s("cite", fmta("\\cite{<>}<>", 
    { i(1), i(0) }
  )), 

} 
