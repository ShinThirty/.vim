vim9script

if exists('g:__loaded_line_manipulation')
  finish
endif
g:__loaded_line_manipulation = 1

# Move lines up/down
# http://vim.wikia.com/wiki/Moving_lines_up_or_down
nnoremap <silent> <A-DOWN> :m .+1<CR>==
nnoremap <silent> <A-UP> :m .-2<CR>==
inoremap <silent> <A-DOWN> <Esc>:m .+1<CR>==gi
inoremap <silent> <A-UP> <Esc>:m .-2<CR>==gi
vnoremap <silent> <A-DOWN> <ScriptCmd>MoveBlockDown()<CR>
vnoremap <silent> <A-UP> <ScriptCmd>MoveBlockUp()<CR>

# Split line
nnoremap <silent> M <ScriptCmd>SplitLine()<CR>

def SplitLine()
  # Do a split
  exe "normal! i\<CR>\<ESC>"

  # Remember position and last search expression
  normal! mw
  var saved_search = @/

  # Remove any trailing whitespace characters from the line above
  silent! -1 s/\v +$//

  # Restore last search expression
  nohlsearch
  @/ = saved_search

  # Restore cursor position
  normal! `w
enddef

# Borrowed from 'matze/vim-move': Plugin to move lines and selections up and down
# https://github.com/matze/vim-move
def MoveBlockDown()
  var firstline = line("'<")
  var lastline = line("'>")
  execute 'silent!' firstline ',' lastline "move '>+1"
  normal! gv=gv
enddef

def MoveBlockUp()
  var firstline = line("'<")
  var lastline = line("'>")
  execute 'silent!' firstline ',' lastline "move '<-2"
  normal! gv=gv
enddef
