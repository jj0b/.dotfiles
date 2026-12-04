-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Insert mode: home-row escape (common alternative to reaching for Esc)
do
  local o = { silent = true, desc = "Exit insert mode" }
  vim.keymap.set("i", "jk", "<Esc>", o)
  vim.keymap.set("i", "kj", "<Esc>", o)
end

-- <C-h/j/k/l> move between Neovim splits. At the edge of the layout, hand off to Rex
-- (`rex focus <dir>`) so the same keys reach the neighboring Rex pane. Outside Rex
-- (no REX_BLOCK) they behave like LazyVim's plain window navigation.
-- Schedule so these win over LazyVim's VeryLazy <C-w> maps.
-- Normal mode only — keep insert <C-k> for LSP signature help.
vim.schedule(function()
  local function nav(wincmd, dir)
    return function()
      local win = vim.api.nvim_get_current_win()
      vim.cmd("wincmd " .. wincmd)
      if vim.api.nvim_get_current_win() == win and vim.env.REX_BLOCK then
        vim.fn.jobstart({ "rex", "focus", dir })
      end
    end
  end
  local o = { silent = true, noremap = true }
  vim.keymap.set("n", "<C-h>", nav("h", "left"), vim.tbl_extend("force", o, { desc = "Go to left window or Rex pane" }))
  vim.keymap.set("n", "<C-j>", nav("j", "down"), vim.tbl_extend("force", o, { desc = "Go to lower window or Rex pane" }))
  vim.keymap.set("n", "<C-k>", nav("k", "up"), vim.tbl_extend("force", o, { desc = "Go to upper window or Rex pane" }))
  vim.keymap.set("n", "<C-l>", nav("l", "right"), vim.tbl_extend("force", o, { desc = "Go to right window or Rex pane" }))
end)
