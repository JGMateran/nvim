vim.loader.enable()

vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("UserPackHooks", { clear = true }),
  callback = function(ev)
    local kind = ev.data.kind
    local name = ev.data.spec.name
    if kind ~= "install" and kind ~= "update" then
      return
    end

    if name == "nvim-treesitter" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      pcall(vim.cmd, "TSUpdate")
    end
  end,
})

require("greg.globals")
require("greg.autocmds")
require("greg.mappings")
require("greg.plugins")
