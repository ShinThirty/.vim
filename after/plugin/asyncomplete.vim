if &diff || exists('g:__loaded_asyncomplete')
  finish
endif
let g:__loaded_asyncomplete = 1

" Load asyncomplete
packadd asyncomplete
packadd asyncomplete-look
packadd asyncomplete-buffer
packadd asyncomplete-ultisnips
packadd asyncomplete-file

" Allow modifying the completeopt variable, or it will be overridden all the time
let g:asyncomplete_auto_completeopt = 0
set completeopt=menu,menuone,popup,noselect,noinsert

" If Vim beeps during completion
set belloff+=ctrlg

" Don't give completion related messages
set shortmess+=c

" Setup sources
augroup completion_source
  autocmd!
  autocmd User asyncomplete_setup call asyncomplete#register_source(asyncomplete#sources#ale#get_source_options({
        \ 'priority': 10,
        \ }))
  autocmd User asyncomplete_setup call asyncomplete#register_source(asyncomplete#sources#buffer#get_source_options({
        \ 'name': 'buffer',
        \ 'allowlist': ['*'],
        \ 'blocklist': ['go'],
        \ 'completor': function('asyncomplete#sources#buffer#completor'),
        \ 'config': {
        \    'max_buffer_size': 5000000,
        \  },
        \ }))
  autocmd User asyncomplete_setup call asyncomplete#register_source(asyncomplete#sources#file#get_source_options({
        \ 'name': 'file',
        \ 'allowlist': ['*'],
        \ 'priority': 10,
        \ 'completor': function('asyncomplete#sources#file#completor')
        \ }))
  autocmd User asyncomplete_setup call asyncomplete#register_source({
        \ 'name': 'look',
        \ 'allowlist': ['text', 'markdown'],
        \ 'completor': function('asyncomplete#sources#look#completor'),
        \ })
  autocmd User asyncomplete_setup call asyncomplete#register_source(asyncomplete#sources#ultisnips#get_source_options({
        \ 'name': 'ultisnips',
        \ 'allowlist': ['*'],
        \ 'completor': function('asyncomplete#sources#ultisnips#completor'),
        \ }))
augroup END

" Tab completion
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"

" Smart <CR> logic
inoremap <expr> <CR> <SID>SmartCR()

function s:SmartCR()
  if pumvisible()
    return asyncomplete#close_popup()
  endif

  if delimitMate#WithinEmptyPair()
    call feedkeys("\<Plug>delimitMateCR")
    return ''
  endif

  return "\<CR>"
endfunction
