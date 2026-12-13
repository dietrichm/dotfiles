local loaded, treesitter = pcall(require, 'nvim-treesitter')
if not loaded then
  return
end

treesitter.install {
  'css',
  'go',
  'gotmpl',
  'html',
  'javascript',
  'php',
  'python',
  'sql',
  'typescript',
  'yaml',
}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('dotfiles_treesitter', { clear = true }),
  callback = function()
    if vim.bo.buftype == '' and pcall(vim.treesitter.start) then
      vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
      vim.wo.foldmethod = 'expr'
      if vim.bo.filetype == 'php' then
        vim.bo.syntax = 'ON'
      end
    end
  end,
})

require('treesitter-context').setup {
  max_lines = 5,
  multiline_threshold = 1,
  trim_scope = 'inner',
}
