if exists('g:__loaded_line_manipulation')
  finish
endif
let g:__loaded_line_manipulation = 1

" Move lines up/down
" http://vim.wikia.com/wiki/Moving_lines_up_or_down
nnoremap <silent> <A-DOWN> :m .+1<CR>==
nnoremap <silent> <A-UP> :m .-2<CR>==
inoremap <silent> <A-DOWN> <Esc>:m .+1<CR>==gi
inoremap <silent> <A-UP> <Esc>:m .-2<CR>==gi
vnoremap <silent> <A-DOWN> :call <SID>MoveBlockDown()<CR>
vnoremap <silent> <A-UP> :call <SID>MoveBlockUp()<CR>

" Split line
nnoremap <silent> M :call <SID>SplitLine()<CR>

function s:SplitLine()
  " Do a split
  exe "normal! i\<CR>\<ESC>"

  " Remember position and last search expression
  normal! mw
  let _s = @/

  " Remove any trailing whitespace characters from the line above
  silent! -1 s/\v +$//

  " Restore last search expression
  nohlsearch
  let @/ = _s

  " Restore cursor position
  normal! `w
endfunction

" Borrowed from 'matze/vim-move': Plugin to move lines and selections up and down
" https://github.com/matze/vim-move
function! s:MoveBlockDown() range
  execute 'silent!' a:firstline ',' a:lastline "move '>+1"
  normal! gv=gv
endfunction

function! s:MoveBlockUp() range
  execute 'silent!' a:firstline ',' a:lastline "move '<-2"
  normal! gv=gv
endfunction
