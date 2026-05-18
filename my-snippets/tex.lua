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
    "\\begin{figure}[H]\n\t\\centering\n\t\\includegraphics[width=0.8\\textwidth]{<>}\n\t\\caption{<>}\n\t\\label{fig:<>}\n\\end{figure}",
    { i(1, "image_name"), i(2, "caption_text"), i(3, "label_name") }
  )),

  s("tikzcd", fmta(
    "\\begin{tikzcd}\n\t<>\n\\end{tikzcd}",
    { i(1) }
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

  -- Frey Curve 相关代数数论符号
  s("qq", t("\\mathrm{Q}_q")), 
  s("Qq", t("\\overline{\\mathrm{Q}_q}")), 
  s("fq", t("\\mathbb{F}_q")),
  s("Fq", t("\\overline{\\mathbb{F}_q}")), 
  s("Eqq", t("\\mathrm{E}(\\mathrm{Q}_q)")), 
  s("EQq", t("\\mathrm{E}(\\overline{\\mathrm{Q}_q})")), 
  s("A", t("\\mathbb{A}")), 
  s("P", t("\\mathbb{P}")),

  -- ==========================================
  -- 【含跳转的高级排版公式】
  -- ==========================================
  s({trig = "ff", snippetType="snippet"}, fmta("\\frac{<>}{<>}<>", { i(1), i(2), i(0) })),
  s({trig = "dv", snippetType="snippet"}, fmta("\\frac{\\mathrm{d} <>}{\\mathrm{d}<>}<>", { i(2), i(1), i(0) })),
  s({trig = "sum", snippetType="snippet"}, fmta("\\sum_{<>}^{<>} <>", { i(1, "i=1"), i(2, "\\infty"), i(0) })),
  s("int", fmta("\\int_{<>}^{<>} <> \\, d<>", { i(1, "a"), i(2, "b"), i(4), i(3, "x") })),
  s({trig = "EE", snippetType="snippet"}, fmta("\\mathbb{E}\\left[ <> \\right]<>", { i(1), i(0) })),
  s({trig = "PP", snippetType="snippet"}, fmta("\\mathbb{P}^{<>}<>", { i(1, "n"), i(0) })),
}
