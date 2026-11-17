vim9script

if exists('g:__loaded_formatting')
  finish
endif
g:__loaded_formatting = 1

# Whitespace and tabs
# - tabstop, width of a tab chracter
# - expandtab, cause spaces to be used instead of tabs
# - softtabstop, number of spaces inserted by Tab when expandtab is on.
# - shiftwidth, number of spaces to insert/remove for indentation at the BOL (only used for >>)
# Local ftplugin settings usually override these global ones
set tabstop=2 shiftwidth=2 softtabstop=-1 expandtab

# <Tab> in front of a line inserts blanks according to shiftwidth
set smarttab

# Auto indentation
# Preserve the same level of indentation each time we create a new line in Insert mode.
# Also, do smart autoindenting when starting a new line.
set autoindent
set smartindent

# Use soft wraps
# Limitation: you cannot have soft wrap at specified line width (textwidth is responsible for hard wraps). The only workaround is to limit the width of the window using "set columns = 80"
set wrap

# Toggle wrap
nnoremap <leader>tw :<C-u>setl wrap!<CR>

# Strip trailing whitespace (listchars marks it) in the range, or the whole buffer
command! -range=% StripWhitespace {
  const view = winsaveview()
  keeppatterns :<line1>,<line2>s/\s\+$//e
  winrestview(view)
}

# no octal numbering for <C-A> and <C-X>
set nrformats-=octal
