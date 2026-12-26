vim.pack.add({
  "https://github.com/supermaven-inc/supermaven-nvim",
})

local supermaven = require("supermaven-nvim")

supermaven.setup({
  ignore_filetypes = {
    ["snacks_picker_input"] = true,
    ["snacks_input"] = true,
    ["oil"] = true,
  },
})
