" Allow modifying the completeopt variable, or it will be overridden all the time
let g:asyncomplete_auto_completeopt = 0
set completeopt=menu,menuone,popup,noselect,noinsert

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
inoremap <expr> <cr>    pumvisible() ? asyncomplete#close_popup() : "\<cr>"
