local loaded, mini_pick = pcall(require, 'mini.pick')
if not loaded then
  return
end

mini_pick.setup {
  source = {
    show = mini_pick.default_show,
  },
}

local builtin = mini_pick.builtin
local map = vim.keymap.set

map('n', '<Leader>o', builtin.files)
map('n', '<Leader>O', function()
  builtin.cli(
    { command = { 'rg', '--files', '--no-follow', '--color=never', '--no-ignore-vcs' } },
    { source = { name = 'Files (rg --no-ignore-vcs)' } }
  )
end)
map('n', '<Leader>b', builtin.buffers)
map('n', '<Leader>fs', function()
  local file_root = vim.fn.expand('%:t:r')
  local file_root_without_test = file_root:gsub('_test$', ''):gsub('Test$', '')
  vim.schedule(function()
    mini_pick.set_picker_query { "'", file_root_without_test }
  end)
  builtin.files()
end)
map('n', '<Leader>pr', builtin.resume)
