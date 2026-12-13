if vim.fn.has('nvim-0.13') ~= 1 then
  vim.notify('This configuration requires Neovim 0.13 or later.', vim.log.levels.ERROR)
  return
end

vim.g.mapleader = vim.keycode('<Space>')
vim.g.loaded_fzf = 1
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

vim.opt.complete:remove('t')
vim.o.completeopt = 'menu,menuone,popup,noinsert,fuzzy'
vim.opt.cpoptions:append('Z')
vim.o.cursorline = true
vim.o.cursorlineopt = 'number'
vim.o.exrc = true
vim.o.foldlevelstart = 99
vim.o.grepprg = 'rg --color=never --no-heading --with-filename --line-number --column'
vim.opt.guicursor:append('a:Cursor')
vim.opt.guicursor:append('a:blinkon500-blinkoff500')
vim.o.hlsearch = false
vim.o.ignorecase = true
vim.o.linebreak = true
vim.o.list = true
vim.o.listchars = 'tab:▏ ,extends:»,precedes:«,trail:·,nbsp:␣'
vim.o.number = true
vim.o.pummaxwidth = 100
vim.o.pumwidth = 20
vim.o.ruler = false
vim.o.scrolloff = 2
vim.opt.shortmess:append('I')
vim.o.showmode = true
vim.o.signcolumn = 'yes'
vim.o.smartcase = true
vim.o.spelllang = 'en_gb'
vim.o.switchbuf = 'useopen,uselast'
vim.o.title = true
vim.o.titlestring = 'nvim ' .. vim.fs.basename(vim.env.PWD)
vim.o.undofile = true
vim.o.updatetime = 300
vim.o.winborder = 'rounded'

if vim.o.statusline:sub(1, 1) ~= ' ' then
  vim.opt.statusline:prepend(' ')
end

require('vim._core.ui2').enable()
vim.cmd.packadd { 'cfilter', bang = true }
vim.pack.add {
  'https://github.com/knubie/vim-kitty-navigator',
  'https://github.com/lewis6991/async.nvim',
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/nvim-mini/mini.nvim',
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/nvim-treesitter/nvim-treesitter-context',
  'https://github.com/stevearc/oil.nvim',
  'https://github.com/vim-test/vim-test',
}

vim.g.PHP_noArrowMatching = 1
vim.g.qf_disable_statusline = 1
vim.g['test#neovim#start_normal'] = 1
vim.g['test#neovim#term_position'] = 'botright 15'
vim.g['test#strategy'] = 'neovim'

vim.api.nvim_create_user_command('Grep', [[:silent grep! <args>]], { nargs = '+', complete = 'file' })
vim.api.nvim_create_user_command('LspInfo', [[:checkhealth vim.lsp]], {})
vim.api.nvim_create_user_command('Only', [[:only | :e <args>]], { nargs = 1, complete = 'file' })
vim.api.nvim_create_user_command('PhpstanBaseline', [[:silent lgrep %:. phpstan-baseline.neon]], {})

require('dotfiles.colorscheme')
require('dotfiles.autocmds')
require('dotfiles.diagnostics')
require('dotfiles.treesitter')
require('dotfiles.mini')
require('dotfiles.gitsigns')
require('dotfiles.fs')
require('dotfiles.mappings')
