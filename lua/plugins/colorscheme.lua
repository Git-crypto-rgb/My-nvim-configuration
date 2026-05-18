-- lua/plugins/colorscheme.lua
return {
  {
    "folke/tokyonight.nvim",
    lazy = false, 
    priority = 1000, 
    config = function()
      vim.cmd.colorscheme("tokyonight")
    end,
  },
  {
    "ellisonleao/gruvbox.nvim",
    lazy = true, 
    priority = 1000,
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    priority = 1000,
  },
}
