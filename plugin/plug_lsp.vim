if &diff || exists('g:__loaded_lsp')
  finish
endif
let g:__loaded_lsp = 1

" Load lsp
packadd lsp
packadd snippets
packadd ultisnips
packadd lsp-snippets
packadd lsp-ultisnips

" Lsp general configurations
let g:lsp_diagnostics_float_cursor = 1
let g:lsp_diagnostics_signs_priority = 11
let g:lsp_format_sync_timeout = 1000
let g:lsp_semantic_enabled = 1

" If you want :UltiSnipsEdit to split your window.
let g:UltiSnipsEditSplit                = 'vertical'

" Trigger configuration. You need to change this to something other than <tab>
let g:UltiSnipsExpandTrigger            = '<c-f>'
let g:UltiSnipsJumpForwardTrigger       = '<c-f>'
let g:UltiSnipsJumpBackwardTrigger      = '<c-b>'
let g:UltiSnipsListSnippets             = '<c-x><c-s>'

" Disable removing select mode mappings
let g:UltiSnipsRemoveSelectModeMappings = 0

" Call the lsp server on attach callback
augroup lsp_install
  au!
  autocmd User lsp_buffer_enabled call _#lsp#on_lsp_buffer_enabled()
augroup END

" Set popup window colorscheme
highlight PopupWindow ctermbg=NONE guibg=NONE
augroup lsp_float_colours
  autocmd!
  autocmd User lsp_float_opened
        \ call setwinvar(lsp#document_hover_preview_winid(),
        \		       '&wincolor', 'PopupWindow')
augroup END

" hls
if executable('haskell-language-server-wrapper')
  augroup lsp_register_hls
    au!
    autocmd User lsp_setup call lsp#register_server({
          \   'name': 'hls',
          \   'cmd': {serverinfo->['haskell-language-server-wrapper', '--lsp']},
          \   'root_uri': {server_info->lsp#utils#path_to_uri(
          \     lsp#utils#find_nearest_parent_file_directory(
          \         lsp#utils#get_buffer_path(),
          \         ['.cabal', 'stack.yaml', 'cabal.project', 'package.yaml', 'hie.yaml', '.git'],
          \     ))},
          \   'initialization_options': {'haskell': {'formattingProvider': 'fourmolu'}},
          \   'allowlist': ['haskell', 'lhaskell'],
          \ })
  augroup END
endif

" vimls
if executable('vim-language-server')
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
endif
