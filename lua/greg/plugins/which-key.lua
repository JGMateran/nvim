vim.pack.add({
  "https://github.com/folke/which-key.nvim",
})

require("which-key").setup({
  preset = "modern",
  win = {
    border = "rounded",
  },
  plugins = {
    marks = true,
    registers = true,
    spelling = {
      enabled = true,
      suggestions = 20,
    },
  },
})

require("which-key").add({
  { "<leader>f", group = " Find" },
  { "<leader>g", group = " Git" },
  { "<leader>x", group = " Trouble" },
  { "<leader>c", group = " Code" },
  { "<leader>h", group = " Hunk (Gitsigns)" },
  { "<leader>b", group = " Buffer" },
  { "<leader>u", group = " Undo / UI" },
  { "<leader>p", group = " Present / Yank" },
  { "<leader>t", group = " Toggle" },
  { "<leader>w", group = " Window" },
  { "<leader>q", group = " Session / Quit" },
  { "<leader>i", group = " Insert" },
})
