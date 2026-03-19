vim9script

if exists('g:__loaded_insert')
  finish
endif
g:__loaded_insert = 1

# Allow Backspace to work over indent, line endings, and start of insert. By default Backspace works only against inserted text
set backspace=indent,eol,start

# Tweak autocompletion behavior for <C-n>/<C-p> in insert mode
# Default is ".,w,b,u,t,i" without "i", where:
# . - scan current buffer. Same to invoking <C-x><C-n> individually
# w - buffers in other windows
# b - loaded buffers in buffer list
# u - unloaded buffers in buffer list
# t - tags. Same to invoking <C-x><C-]> individually
# i - included files. We don't need this.
# kspell, when spell check is active, use words from spellfiles
set complete-=i
set complete+=kspell

# Like smartcase, but for completion
set infercase

# Drop into insert mode on Backspace
nnoremap <BS> i<BS>

# In Insert mode, treat paste as a separate undoable operation
# Which can be undone with '<C-o>u'
inoremap <C-r> <C-g>u<C-r>

# <C-v>p/P, paste from system clipboard in insert mode
inoremap <C-v>p <ESC>pi
inoremap <C-v>P <ESC>Pi

# Retain original <C-v> behavior, insert character by code
# 'c' for character
inoremap <C-v>c <C-v>

# Insert digraph, 'd' for digraph
inoremap <C-v>d <C-k>
