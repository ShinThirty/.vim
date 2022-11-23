if &diff || exists('g:__loaded_lsp')
  finish
endif
let g:__loaded_lsp = 1

" Load lsp
packadd lsp

" Lsp general configurations
let g:lsp_diagnostics_float_cursor = 1
let g:lsp_diagnostics_signs_priority = 11
let g:lsp_format_sync_timeout = 1000
let g:lsp_inlay_hints_enabled = 1
let g:lsp_semantic_enabled = 1

" Call the lsp server on attach callback
augroup lsp_install
  au!
  autocmd User lsp_buffer_enabled call _#lsp#on_lsp_buffer_enabled()
augroup END

" vimls
" https://github.com/iamcco/vim-language-server
augroup lsp_register_vimls
  au!
  autocmd User lsp_setup call lsp#register_server({
        \   'name': 'vimls',
        \   'cmd': {serverinfo->['vim-language-server', '--stdio']},
        \   'initialization_options': {
        \     'isNeovim': has('nvim'),
        \     'vimruntime': $VIMRUNTIME,
        \     'runtimepath': &rtp,
        \     'iskeyword': &isk . ',:',
        \     'diagnostic': {'enable': v:true}},
        \   'allowlist': ['vim'],
        \ })
augroup END
