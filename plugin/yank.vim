vim9script

if exists('g:__loaded_yank')
  finish
endif
g:__loaded_yank = 1

# makes highlighted yank persistent
g:highlightedyank_highlight_duration = 1000

# Clipboard
if has('clipboard')
  set clipboard=unnamed
  if has('unnamedplus')
    set clipboard+=unnamedplus
  endif
endif

# Normalize Y behavior to yank till the end of line
nnoremap Y y$
