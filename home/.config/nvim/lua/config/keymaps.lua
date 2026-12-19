vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>w", "<cmd>wa!<cr>")
vim.keymap.set("n", "<leader>q", "<cmd>q!<cr>")

vim.keymap.set("n", "<leader>mp", function()
  if vim.env.TMUX then
    vim.system { "tmux", "split-window", "-h", "mdfried", "-w", vim.fn.expand "%:p" }
  end
end)
