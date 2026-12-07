vim.opt_local.spell = true
vim.opt_local.list = false
vim.b.editorconfig = false

if vim.api.nvim_get_current_line() == '' then
  vim.cmd.startinsert()
end
