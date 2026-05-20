local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local t = ls.text_node
local fmta = require("luasnip.extras.fmt").fmta

return {
  -- ==========================================
  -- 【你的基础数学缩写】
  -- ==========================================
  s("end", fmta("\\mathrm{End}(<>)", { i(1, "E") })),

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

  -- ==========================================
  -- 【括号与环境配对】
  -- ==========================================
  s("(", fmta("(<>)<>", { i(1), i(0) })),
  s("[", fmta("[<>]<>", { i(1), i(0) })),
  s("{", fmta("\\{<>\\}<>", { i(1), i(0) })),
  
  -- ==========================================
  -- 【绝对核心：美元符号】
  -- ==========================================
  s("mk", fmta("$<>$<>", { i(1), i(0) })),   -- 行内公式
  s("dm", fmta("$$<>$$<>", { i(1), i(0) })), -- 行间公式

  -- ==========================================
  -- 【纯文本逻辑与数学符号】
  -- ==========================================
  s("->", t("\\rightarrow ")),
  s("=>", t("\\Rightarrow ")),
  s("ift", t("\\infty ")),
  s("1", t("\\forall ")), 
  s("2", t("\\exists ")),

  --  
  s("rm", fmta("\\mathrm{<>}<>", 
    { i(1), i(0) }
  )),
  s("bb", fmta("\\mathbb{<>}<>", 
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
  s("R", t("\\mathbb{R}")),
  s("C", t("\\mathbb{C}")),
  s("Z", t("\\mathbb{Z}")),
  s("N", t("\\mathbb{N}")),
  s("Q", t("\\mathbb{Q}")),
  s("ker", t("\\mathrm{ker}")),
  s("im", t("\\mathrm{im}")),
  s("cok", t("\\mathrm{coker}")),
  s("id", t("\\mathrm{id}")),

  -- ==========================================
  -- 【基础抽象代数 (Abstract Algebra)】
  -- ==========================================
  s("ch", t("\\mathrm{char}")),
  s("ord", t("\\mathrm{ord}")),
  s("Orb", t("\\mathrm{Orb}")),
  s("Stab", t("\\mathrm{Stab}")),

  -- ==========================================
  -- 【数论 (Number Theory)】
  -- ==========================================
  s("bmu", t("\\boldsymbol{\\mu}")),
  s("pru", t("\\boldsymbol{\\mu}^{\\mathrm{prim}}")),

  -- ==========================================
  -- 【几何群论 (Geometric Group Theory)】
  -- ==========================================
  s("PSL", t("\\mathrm{PSL}")),
  s("PGL", t("\\mathrm{PGL}")),

  -- ==========================================
  -- 【表示论 (Representation Theory)】
  -- ==========================================
  s("Ind", t("\\mathrm{Ind}")),
  s("Res", t("\\mathrm{Res}")),

  -- ==========================================
  -- 【交换代数 (Commutative Algebra)】
  -- ==========================================
  s("gr", t("\\mathrm{gr}")),

  -- ==========================================
  -- 【同调代数 (Homological Algebra)】
  -- ==========================================
  s("Hom", t("\\mathrm{Hom}")),
  s("End", t("\\mathrm{End}")),
  s("Aut", t("\\mathrm{Aut}")),
  s("Tor", t("\\mathrm{Tor}")),
  s("Ext", t("\\mathrm{Ext}")),
  s("Out", t("\\mathrm{Out}")),
  s("Inn", t("\\mathrm{Inn}")),

  -- ==========================================
  -- 【伽罗瓦理论与代数数论 (Galois Theory & ANT)】
  -- ==========================================
  s("Gal", t("\\mathrm{Gal}")),
  s("op", t("\\mathrm{op}")),
  s("Nm", t("\\mathrm{Nm}")),
  s("Tr", t("\\mathrm{Tr}")),
  s("Frac", t("\\mathrm{Frac}")),
  s("Cl", t("\\mathrm{Cl}")),
  s("pp", t("\\mathfrak{P}")),
  s("Frob", t("\\mathrm{Frob}")),
  s("ur", t("\\mathrm{ur}")),

  -- ==========================================
  -- 【代数几何 (Algebraic Geometry)】
  -- ==========================================
  s("A", t("\\mathbb{A}")),
  s("P", t("\\mathbb{P}")),
  s("Pic", t("\\mathrm{Pic}")),
  s("Div", t("\\mathrm{Div}")),
  s("PDiv", t("\\mathrm{PDiv}")),
  s("CH", t("\\mathrm{CH}")),
  s("Spec", t("\\mathrm{Spec}")),
  s("Proj", t("\\mathrm{Proj}")),
  s("Bl", t("\\mathrm{Bl}")),
  s("Os", t("\\mathcal{O}")),
  s("p", t("\\mathfrak{p}")),
  s("q", t("\\mathfrak{q}")),
  s("m", t("\\mathfrak{m}")),
  s("Germ", t("\\mathrm{Germ}")),
  s("res", t("\\mathrm{res}")),
  s("L", t("\\mathcal{L}")), 
  s("Gr", t("\\mathrm{Gr}")), 

  -- ==========================================
  -- 【算术几何与椭圆曲线 (Arithmetic & Elliptic Curves)】
  -- ==========================================
  s("tors", t("\\mathrm{tors}")),
  s("ns", t("\\mathrm{ns}")),

  -- ==========================================
  -- 【流形与李群 (Manifolds & Lie Groups)】
  -- ==========================================
  s("dR", t("\\mathrm{dR}")),
  s("GL", t("\\mathrm{GL}")),
  s("SL", t("\\mathrm{SL}")),
  s("U", t("\\mathrm{U}")),
  s("SU", t("\\mathrm{SU}")),
  s("Or", t("\\mathrm{O}")),
  s("SO", t("\\mathrm{SO}")),
  s("Sp", t("\\mathrm{Sp}")),
  s("exp", t("\\mathrm{exp}")),
  s("log", t("\\mathrm{log}")),

  -- ==========================================
  -- 【范畴论 (Categorical Stuff)】
  -- ==========================================
  s("Set", t("\\mathbf{Set}")),
  s("Gp", t("\\mathbf{Gp}")),
  s("Top", t("\\mathbf{Top}")),
  s("Comp", t("\\mathbf{Comp}")),
  s("pTop", t("\\mathbf{Top}_*")),
  s("hTop", t("\\mathbf{hTop}")),
  s("AbGp", t("\\mathbf{AbGp}")),
  s("TopGp", t("\\mathbf{TopGp}")),
  s("Ring", t("\\mathbf{Ring}")),
  s("CRing", t("\\mathbf{CRing}")),
  s("Rng", t("\\mathbf{Rng}")),
  s("Fld", t("\\mathbf{Fld}")),
  s("fdVect", t("\\mathbf{fdVect}")),
  s("Vect", t("\\mathbf{Vect}")),
  s("VectK", t("\\mathbf{Vect}_\\mathbb{K}")),
  s("Mod", t("\\mathbf{Mod}")),
  s("RMod", t("_\\mathbf{R}\\mathbf{Mod}")),
  s("pDiff", t("\\mathbf{Diff}_*")),
  s("Diff", t("\\mathbf{Diff}")),
  s("Sh", t("\\mathbf{Sh}")),
  s("Sch", t("\\mathbf{Sch}")),
  s("AffSch", t("\\mathbf{AffSch}")),
  s("Var", t("\\mathbf{Var}")),
  s("FldExt", t("\\mathbf{FldExt}")),
  s("EC", t("\\mathbf{EC}")),
  s("AbVar", t("\\mathbf{AbVar}")),
  s("AlgGp", t("\\mathbf{AlgGp}")),
  s("GpSch", t("\\mathbf{GpSch}")),
  s("Rep", t("\\mathbf{Rep}")),
  s("Ob", t("\\mathrm{Ob}")),
  s("Mor", t("\\mathrm{Mor}")),

  -- ==========================================
  -- 【概率论 (Probability)】
  -- ==========================================
  s("E", t("\\mathbb{E}")),
  s("Vari", t("\\mathrm{Var}")),
 


  s("qq", t("\\mathrm{Q}_q")), 
  s("Qq", t("\\overline{\\mathrm{Q}_q}")), 
  s("fq", t("\\mathbb{F}_q")),
  s("Fq", t("\\overline{\\mathbb{F}_q}")), 
  s("Eqq", t("\\mathrm{E}(\\mathrm{Q}_q)")), 
  s("EQq", t("\\mathrm{E}(\\overline{\\mathrm{Q}_q})")), 


  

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
