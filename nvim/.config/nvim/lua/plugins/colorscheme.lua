return {
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true,
      overrides = function()
        return { StatusLine = { bg = "none" } }
      end,
      colors = {
        theme = { all = { ui = { bg_gutter = "none", float = { bg = "none", bg_border = "none" } } } },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "kanagawa" },
  },
}
