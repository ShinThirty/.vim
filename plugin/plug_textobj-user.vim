vim9script

g:vim_textobj_parameter_mapping = 'a'
g:pastedtext_select_key = 'iP'

augroup textobj_sentence
  autocmd!
  autocmd FileType markdown textobj#sentence#init()
  autocmd FileType textile textobj#sentence#init()
augroup END

augroup textobj_quote
  autocmd!
  autocmd FileType markdown textobj#quote#init({'educate': 0})
  autocmd FileType textile textobj#quote#init({'educate': 0})
  autocmd FileType text textobj#quote#init({'educate': 0})
augroup END

map <silent> <leader>qc <Plug>ReplaceWithCurly
map <silent> <leader>qs <Plug>ReplaceWithStraight
map <silent> <leader>Sq <Plug>SurroundWithDouble
map <silent> <leader>SQ <Plug>SurroundWithSingle
