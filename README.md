# 💻 dotfiles

This repository contains configuration files and [Lua](https://neovim.io/doc/user/lua.html) code for my working environment on Linux.
The centrepieces of this environment are [kitty](https://sw.kovidgoyal.net/kitty/) and [Neovim](https://neovim.io/).

Development (writing code and commits) happens in AI coding agents; Neovim is used for navigating and reading code.

If you are looking for my Neovim config, you can find it in [`nvim/.config/nvim`](nvim/.config/nvim).

## Design principles

 * Keep the config stable by relying on the defaults; only change what genuinely helps.
 * Prefer builtins over plugins, and drop plugins once a builtin covers them.
 * Keep mappings and settings minimal; remove anything redundant.
 * Minimise visual distraction: sparse highlighting, plain dark colours, quiet statusline.

## Dependencies

The following is required for installing and using these dotfiles:

 * Linux
 * git
 * zsh
 * make
 * [Stow](http://www.gnu.org/software/stow/)

### Optional

When installed (i.e. using a package manager), [fzf](https://github.com/junegunn/fzf) will be used in zsh shells for [completion selection](https://github.com/Aloxaf/fzf-tab).

Depending on which [config packages](#config-packages) are installed, these dependencies are also required:

 * `git`
     * [Delta](https://github.com/dandavison/delta)
     * [bat](https://github.com/sharkdp/bat) for updated syntax files
 * `kitty`
     * [JetBrains Mono](https://github.com/JetBrains/JetBrainsMono)
 * `nvim`
     * [Neovim](https://neovim.io/) 0.13 or later
     * [ripgrep](https://github.com/BurntSushi/ripgrep)
     * [wl-clipboard](https://github.com/bugaevc/wl-clipboard)
     * [Tree-sitter CLI](https://github.com/nvim-treesitter/nvim-treesitter/blob/main/README.md#requirements)

## Installation

 * In the repo, execute `git submodule update --init`.
 * Edit `~/.zshenv` to read `export ZDOTDIR="$HOME/repos/dotfiles/zsh"` (adapt directory).
 * Execute `make` in the repo to install all config packages.

### Config packages

Run `make list` to list the available packages.

If you wish to only install specific packages, pass them as additional arguments to make, i.e.: `make kitty git`.

### Updating

Run `nvim +packupdate` to update all plugins.

### Neovim nightly

Nightly versions of Neovim can be downloaded as `~/bin/nvim` using `update-nvim-nightly`.
This requires [gh](https://cli.github.com/) to be installed.

## Custom configuration

### zsh

Given direnv is installed, specific environment variables can be exported in `.envrc` files which are loaded automatically upon entering the (sub)directory.

### Neovim

Project local configuration can be set in `.nvim.lua` or `.nvimrc`.
Here, any desired [Language Servers](https://langserver.org/) (LSP) can be configured and/or enabled. For example:

```lua
vim.lsp.config('gopls', {
  settings = {
    gopls = {
      staticcheck = true,
      gofumpt = true,
      hints = {
        compositeLiteralFields = true,
        parameterNames = true,
      },
    },
  },
})
vim.lsp.enable('gopls')
```

Other dotfiles specific settings that can be set:

* `vim.g.php_tests_prefix`: directory where PHP tests are found (default: `tests/`).

### git

A `~/.local.gitconfig` file can be used to set custom git configuration values.
Here you can use [conditional includes](https://git-scm.com/docs/git-config#_conditional_includes) to set configuration per directory:

```gitconfig
# vi: ft=gitconfig

[user]
	email = me@example.com
[includeIf "gitdir:~/foo/bar/"]
	path = ~/foo/bar/.gitconfig
```

## License

Copyright 2021, Dietrich Moerman.

Released under the terms of the [MIT License](LICENSE).
