# CLAUDE.md - Vim Configuration

## Overview

Minimal vim configuration used as a fallback when neovim isn't available (SSH, quick edits, git commits). Primary editor is neovim. This is a git submodule of the parent dotfiles repo.

## Structure

- `vimrc` - Entry point (vim9script). Options, autocmds, plugin declarations (vim-plug)
- `plugin/` - Keymaps organized by category
  - `colors.vim`, `diff.vim`, `folding.vim`, `formatting.vim`, `git.vim`, `search.vim`, `terminal.vim`, `ui.vim`, `visual.vim`, `window.vim`, `yank.vim`, `insert.vim`, `line-manipulation.vim`, `command.vim`
  - `plug_*.vim` - Plugin-specific configs (dirvish, easyalign, fzf, lightline, undotree, whitespace)
- `after/colors/gruvbox-material.vim` - Gruvbox-material theme overrides (loaded by ColorScheme autocmd)
- `lib/` - Helper functions via vim9script `export def` / `import` (diff, fugitive, search, util, window)
- `plugged/` - vim-plug install directory (not committed)
- `cheatsheet.md` - Key bindings reference

## Key conventions

- **Vim9script**: All files use vim9script syntax, `lib/` uses `export def` / `import`
- **Theme**: gruvbox-material dark hard (original palette)
- **Plugin manager**: vim-plug, plugins declared in `vimrc`
- **Minimal plugin set**: essentials only
- **Built-in packages**: `comment` (gc/gcc) and `hlyank` (yank highlight), enabled via `packadd`
- **Keymaps**: Organized by category in `plugin/*.vim`, plugin-specific in `plugin/plug_*.vim`
- **Keymap groups**: `<leader>f` (find), `<leader>g` (git hunk/signify), `<leader>G` (git fugitive/fzf), `<leader>t` (toggle), `<leader>/` (search)
- **Leader**: Space

## Submodule notes

- This is a git submodule — commits must happen inside this directory
- Parent repo may lack git credentials — use `git format-patch` to generate patches
- Do not specify `-c user.name` or `-c user.email` when committing — the machine's git config already has the correct credentials
