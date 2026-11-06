#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Ian Xu <https://github.com/ianxu4>
# SPDX-License-Identifier: BSD-3-Clause

## alias config
# system-wide config: /etc/gitconfig
# user-wide   config: ~/.gitconfig
# local       config: .git/config
git config --global alias.b   branch
git config --global alias.cm  commit
git config --global alias.co  checkout
git config --global alias.ar  archive
git config --global alias.dt  difftool
git config --global alias.mt  mergetool
git config --global alias.wt  worktree
git config --global alias.sm  submodule
git config --global alias.cp  cherry-pick
git config --global alias.fp  format-patch
git config --global alias.dn  'diff --name-only'
git config --global alias.sn  'show --name-only'
git config --global alias.s   'status --short'
git config --global alias.l   'log --graph --decorate'
git config --global alias.lo  'log --graph --decorate --oneline'
git config --global alias.lp  'log --graph --decorate -p'
git config --global alias.ln  'log --graph --decorate --name-status'

# change the default editor to vim
git config --global core.editor vim

# solve the Chinese garbled problem
git config --global core.quotepath false
