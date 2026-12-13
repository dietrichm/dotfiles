local map = vim.keymap.set

map('i', '<C-u>', '<Nop>')
map('n', '#', [[:setlocal hlsearch | normal! #<CR>]])
map('n', '*', [[:setlocal hlsearch | normal! *<CR>]])
map('n', '-', '<Plug>(nvim-dir-up)')
map('n', '<C-S>', vim.lsp.buf.signature_help)
map('n', '<Leader>da', [[:%bd<CR>]])
map('n', '<Leader>m', [[:silent lmake %<CR>]], { silent = true })
map('n', '<Leader>pC', [[:let @+ = expand('%:.') . " line " . line(".") | echomsg "Copied:" @+<CR>]], { silent = true })
map('n', '<Leader>pc', [[:let @+ = expand('%:.') | echomsg "Copied:" @+<CR>]], { silent = true })
map('n', '<Leader>Pc', [[:let @+ = expand('%:p:~') | echomsg "Copied:" @+<CR>]], { silent = true })
map('n', '<Leader>q', [[:cclose | lclose<CR>]], { silent = true })
map('n', '<Leader>rc', [[:update | TestFile<CR>]], { silent = true })
map('n', '<Leader>rr', [[:update | TestLast<CR>]], { silent = true })
map('n', '<Leader>rt', [[:update | TestNearest<CR>]], { silent = true })
map('n', '<Leader>sw', [[:silent execute 'grep! -Fw -- ' . shellescape(expand('<cword>'))<CR>]], { silent = true })
map('n', '<Leader>sW', [[:silent execute 'grep! -Fw -- ' . shellescape(expand('<cWORD>'))<CR>]], { silent = true })
map('n', '<Leader>w', [[:setlocal wrap!<CR>]])
map('n', '<Space>', '')
map('n', 'g#', [[:setlocal hlsearch | normal! g#<CR>]])
map('n', 'g*', [[:setlocal hlsearch | normal! g*<CR>]])
map('n', 'grd', vim.diagnostic.setloclist)
map('n', 'j', [[v:count == 0 && &bt != 'quickfix' ? 'gj' : 'j']], { expr = true })
map('n', 'k', [[v:count == 0 && &bt != 'quickfix' ? 'gk' : 'k']], { expr = true })
map('n', '{', [[:keepjumps normal! {<CR>]], { silent = true })
map('n', '}', [[:keepjumps normal! }<CR>]], { silent = true })
map('v', '<', [[<gv]])
map('v', '<Leader>s', [["gy :silent execute 'grep! -F -- ' . shellescape(@g)<CR>]], { silent = true })
map('v', '>', [[>gv]])

map('n', '\\', function()
  vim.cmd.setlocal('hlsearch!')
  local ns = vim.api.nvim_create_namespace('nvim.multicursor')
  vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end, { silent = true })

map('n', 'gd', function()
  local clients = vim.lsp.get_clients { bufnr = 0, method = 'textDocument/declaration' }
  if #clients > 0 then
    vim.lsp.buf.declaration()
    return
  end
  vim.cmd.normal { 'gd', bang = true }
end)

map('n', 'q', function()
  if vim.bo.buftype == 'terminal' then
    return ':bd<CR>'
  end
  if vim.bo.buftype == 'quickfix' then
    return '<C-W>c<C-W>p'
  end
  if vim.bo.filetype == 'gitsigns-blame' then
    return '<C-W>c'
  end
  if vim.bo.filetype == 'directory' then
    return ':bd<CR>'
  end
  return 'q'
end, { expr = true, silent = true })

map('n', '<Leader>gi', function()
  vim.bo.grepprg = vim.bo.grepprg == '' and vim.o.grepprg .. ' --no-ignore-vcs' or ''
  vim.cmd.set('grepprg?')
end)

map('n', '+', function()
  vim.lsp.buf.document_highlight()
  vim.api.nvim_create_autocmd('CursorMoved', {
    once = true,
    callback = vim.lsp.buf.clear_references,
  })
end)

map('n', '<Leader>ih', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end)
