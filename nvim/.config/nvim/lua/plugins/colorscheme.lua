-- Catppuccin Frappé, matching Cursor and Rex. LazyVim already ships catppuccin/nvim.
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = { flavour = "frappe" },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-frappe",
    },
  },
}
