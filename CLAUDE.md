# CLAUDE.md - Vim Configuration

## Overview

Minimal vim configuration used as a fallback when neovim isn't available (SSH, quick edits, git commits). Primary editor is neovim. This is a git submodule of the parent dotfiles repo.

## Structure

- `vimrc` - Entry point (vim9script). Options, autocmds, plugin declarations (vim-plug)
- `plugin/` - Keymaps organized by category
  - `colors.vim`, `diff.vim`, `folding.vim`, `formatting.vim`, `git.vim`, `search.vim`, `ui.vim`, `visual.vim`, `window.vim`, `yank.vim`, `insert.vim`, `line-manipulation.vim`, `command.vim`
  - `plug_*.vim` - Plugin-specific configs (autopairs, dirvish, fzf, lightline, matchup, whitespace)
- `after/plugin/` - Post-load plugin configs (colorscheme, easy-align, mergetool, undotree)
- `after/colors/gruvbox.vim` - Gruvbox theme overrides
- `autoload/_/` - Helper functions (diff, fugitive, search, util, window)
- `plugged/` - vim-plug install directory (not committed)

## Key conventions

- **Vim9script**: `vimrc` uses vim9script syntax
- **Theme**: gruvbox dark hard
- **Plugin manager**: vim-plug, plugins declared in `vimrc`
- **Minimal plugin set**: ~28 plugins, essentials only
- **Keymaps**: Organized by category in `plugin/*.vim`, plugin-specific in `plugin/plug_*.vim`
- **Leader**: Space

## Submodule notes

- This is a git submodule — commits must happen inside this directory
- Parent repo may lack git credentials — use `git format-patch` to generate patches
- Git identity not inherited from parent — pass `-c user.name/email` when committing
