local themes = require("theme")
local persist = vim.fs.joinpath(vim.fn.stdpath("state"), "colorscheme")

local packages = vim.tbl_map(function(item)
  return {
    src =  item.repo,
    name = item.name
  }
end, themes.items)

vim.pack.add(packages, { load = false })

for _, item in ipairs(themes.items) do
  if item.setup then
    item.setup()
  end
end

local function get_saved_theme()
  if vim.fn.filereadable(persist) == 1 then
    return vim.fn.readfile(persist)[1]
  end
end

local function load_saved()
  local name = get_saved_theme()
  if not name then return false end
  return pcall(vim.cmd.colorscheme, name)
end

if not load_saved() then
  vim.cmd.colorscheme(themes.fallback)
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("colorscheme_persist", { clear = true }),
  callback = function(ev)
    vim.fn.writefile({ ev.match }, persist)
  end,
})
