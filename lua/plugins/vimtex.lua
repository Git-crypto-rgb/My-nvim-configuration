-- vimtex.lua
-- lua/plugins/vimtex.lua
return {
  "lervag/vimtex",
  lazy = false, 
  init = function()
    vim.g.tex_flavor = "latex"
    vim.g.vimtex_view_method = "sioyek"
    vim.g.vimtex_view_sioyek_exe = "C:\\Users\\ghaoy\\Downloads\\sioyek-release-windows\\sioyek.exe"
    vim.g.vimtex_view_sioyek_options = "--reuse-window"
    vim.g.vimtex_quickfix_mode = 0
    vim.g.vimtex_view_sioyek_reverse_search_edit_cmd = [[
      "nvim --server C:\Program Files\bin\nvim.exe --remote-expr \"\\\"call vimtex#view#reverse_goto(%1, '%2')\\\"\""
    ]]
    vim.g.vimtex_compiler_method = "latexmk"
    vim.g.vimtex_compiler_latexmk = {
      options = { "-pdf", "-pdflatex=xelatex", "-interaction=nonstopmode", "-synctex=1", "-cd" },
    }
  end
}
