if vim.bo.buftype == 'nofile' then
  return
end

vim.opt_local.spell = true
vim.cmd.compiler('markdown')

-- Wrap visual selection in link: [text](cursor).
vim.keymap.set('v', '<Leader>cl', [[c[<C-r>"]()<Left>]], { buf = 0 })
