PKG = stow -v -d "$(MY_CONFIG_ROOT)" -t "$(HOME)"
MAKEFLAGS += --no-print-directory

.PHONY: all
all: agents containers dig direnv git kitty nvim

.PHONY: list
list:
	@grep -F '$$(PKG)' Makefile | grep -v @grep | awk '{print $$2;}'

.PHONY: agents
agents: env
	$(PKG) agents

.PHONY: containers
containers: env
	$(PKG) containers

.PHONY: dig
dig: env
	$(PKG) dig

.PHONY: direnv
direnv: env
	$(PKG) direnv

.PHONY: git
git: env
	$(PKG) git
	-bat cache --build

.PHONY: kitty
kitty: env
	$(PKG) kitty

.PHONY: nvim
nvim: env
	$(PKG) nvim

.PHONY: env
env:
ifndef MY_CONFIG_ROOT
	$(error Please follow install instructions in README.md first)
endif

.PHONY: lint
lint:
	luacheck -q .
	stylua --check --allow-hidden .

.PHONY: nvim-configs.tar.gz
nvim-configs.tar.gz: ROOT ?= $(HOME)/repos
nvim-configs.tar.gz: FILES = $(shell find $(ROOT) -name .nvimrc -o -name .nvim.lua)
nvim-configs.tar.gz:
	tar czPf $@ $(FILES)
