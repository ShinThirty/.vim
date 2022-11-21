if &diff || exists('g:__loaded_ale')
  finish
endif
let g:__loaded_ale = 1

" Load ALE
packadd ale

" Use a floating window for ale's preview window
let g:ale_floating_preview = 1

" Only run linters named in ale_linters settings
let g:ale_linters_explicit = 1

" Hints and suggestion from LSP servers and tsserver will be shown
let g:ale_lsp_suggestions = 1

" Global fixers
let g:ale_fixers = {'*': ['remove_trailing_lines', 'trim_whitespace']}

" Setup ALE keymaps
nmap <silent><leader>ca <Plug>(ale_code_action)
xmap <silent><leader>ca <Plug>(ale_code_action)
nmap <silent><leader>gh <Plug>(ale_find_references)
nmap <silent><leader><leader>f <Plug>(ale_fix)
xmap <silent><leader><leader>f <Plug>(ale_fix)
nmap <silent>gD <Plug>(ale_go_to_definition)
nmap <silent><leader>gi <Plug>(ale_go_to_implementation)
nmap <silent>K <Plug>(ale_hover)
nmap <silent><leader>K <Plug>(ale_detail)
nmap <silent><leader><leader>r <Plug>(ale_rename)
nmap <silent>[d <Plug>(ale_previous_wrap)
nmap <silent>]d <Plug>(ale_next_wrap)
nmap <silent>[E <Plug>(ale_previous_wrap_error)
nmap <silent>]E <Plug>(ale_next_wrap_error)
