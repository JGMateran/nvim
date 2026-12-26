vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
})

require("nvim-treesitter").setup({})

require("nvim-treesitter-textobjects").setup({
  select = { lookahead = true },
  move = { set_jumps = true },
})

local select = require("nvim-treesitter-textobjects.select")
local move = require("nvim-treesitter-textobjects.move")

local select_maps = {
  ["af"] = "@function.outer",
  ["if"] = "@function.inner",
  ["ac"] = "@class.outer",
  ["ic"] = "@class.inner",
  ["al"] = "@loop.outer",
  ["il"] = "@loop.inner",
  ["ab"] = "@block.outer",
  ["ib"] = "@block.inner",
  ["aa"] = "@parameter.inner",
}

for lhs, query in pairs(select_maps) do
  vim.keymap.set({ "x", "o" }, lhs, function()
    select.select_textobject(query, "textobjects")
  end, { desc = "TS " .. query })
end

-- ]c/[c quedan para gitsigns (hunks); las clases usan ]k/[k
local move_maps = {
  goto_next_start = { ["]f"] = "@function.outer", ["]k"] = "@class.outer" },
  goto_next_end = { ["]F"] = "@function.outer", ["]K"] = "@class.outer" },
  goto_previous_start = { ["[f"] = "@function.outer", ["[k"] = "@class.outer" },
  goto_previous_end = { ["[F"] = "@function.outer", ["[K"] = "@class.outer" },
}

for fn, maps in pairs(move_maps) do
  for lhs, query in pairs(maps) do
    vim.keymap.set({ "n", "x", "o" }, lhs, function()
      move[fn](query, "textobjects")
    end, { desc = "TS " .. fn .. " " .. query })
  end
end

local parsers = {
  "vue",
  "astro",
  "bash",
  "css",
  "html",
  "javascript",
  "json",
  "lua",
  "markdown",
  "prisma",
  "regex",
  "tsx",
  "typescript",
  "vim",
  "python",
  "jsdoc",
  "php",
  "ron",
  "rust",
  "toml",
  "vimdoc",
  "sql",
  "http",
  "go",
  "gomod",
  "gosum",
  "gowork",
}

local ts = require("nvim-treesitter")
local installed = {}
for _, lang in ipairs(ts.get_installed()) do
  installed[lang] = true
end

local missing = vim.tbl_filter(function(lang)
  return not installed[lang]
end, parsers)

if #missing > 0 then
  ts.install(missing)
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)

    if lang then
      pcall(vim.treesitter.start, args.buf, lang)
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      vim.opt_local.foldmethod = "expr"
      vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    end
  end,
})

vim.filetype.add({
  extension = {
    mdx = "markdown.mdx",
  },
})
