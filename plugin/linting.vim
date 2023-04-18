scriptencoding utf-8

if &diff || exists('g:__loaded_lsp')
  finish
endif
let g:__loaded_lsp = 1

" Lsp general configurations
let g:lsp_format_sync_timeout = 1000
let g:lsp_semantic_enabled = 1
let g:lsp_ale_diagnostics_severity = 'hint'

" ALE general configurations
let g:ale_floating_preview = 1
let g:ale_floating_window_border = ['│', '─', '╭', '╮', '╯', '╰', '│', '─']
let g:ale_linters_explicit = 1
let g:ale_fixers = {'*': ['remove_trailing_lines', 'trim_whitespace']}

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

" ALE keymaps
nmap <silent> [d <Plug>(ale_previous_wrap)
nmap <silent> ]d <Plug>(ale_next_wrap)
nmap <silent> [E <Plug>(ale_previous_wrap_error)
nmap <silent> ]E <Plug>(ale_next_wrap_error)
nmap <silent> <leader><leader>F <Plug>(ale_fix)
xmap <silent> <leader><leader>F <Plug>(ale_fix)
nmap <silent> <leader>K <Plug>(ale_detail)
nnoremap <silent> <leader><leader>i :ALEInfo<CR>

" bashls
if executable('bash-language-server')
  augroup lsp_register_bashls
    autocmd!
    autocmd User lsp_setup call lsp#register_server({
          \   'name': 'bashls',
          \   'cmd': {server_info->[&shell, &shellcmdflag, 'bash-language-server start']},
          \   'allowlist': ['sh'],
          \ })
  augroup END
endif

" gopls
if executable('gopls')
  augroup lsp_register_gopls
    au!
    autocmd User lsp_setup call lsp#register_server({
          \   'name': 'gopls',
          \   'cmd': {server_info->['gopls', '-remote=auto']},
          \   'initialization_options': {
          \     'completeUnimported': v:true,
          \     'matcher': 'fuzzy',
          \     'ui.inlayhint.hints': {
          \       'assignVariableTypes': v:true,
          \       'compositeLiteralFields': v:true,
          \       'compositeLiteralTypes': v:true,
          \       'constantValues': v:true,
          \       'functionTypeParameters': v:true,
          \       'parameterNames': v:true,
          \       'rangeVariableTypes': v:true,
          \     },
          \     'codelenses': {
          \       'generate': v:true,
          \       'test': v:true,
          \       'run_vulncheck_exp': v:true,
          \     },
          \   },
          \   'allowlist': ['go', 'gomod', 'gohtmltmpl', 'gotexttmpl'],
          \ })
  augroup END
endif

" marksman
if executable('marksman')
  augroup lsp_register_marksman
    au!
    autocmd User lsp_setup call lsp#register_server({
          \   'name': 'marksman',
          \   'cmd': {server_info->['marksman', 'server']},
          \   'initialization_options': {'diagnostics': 'true'},
          \   'allowlist': ['markdown'],
          \ })
  augroup END
endif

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

" pylsp
if executable('pylsp')
  augroup lsp_register_pylsp
    au!
    autocmd User lsp_setup call lsp#register_server({
          \   'name': 'pylsp',
          \   'cmd': {serverinfo->['pylsp']},
          \   'workspace_config': {
          \     'pylsp': {
          \       'plugins': {
          \         'flake8': {'maxLineLength': 120},
          \         'pycodestyle': {'maxLineLength': 120}
          \       }
          \     }
          \   },
          \   'allowlist': ['python'],
          \ })
  augroup END
endif

" terraform-ls
if executable('terraform-ls')
  augroup lsp_register_terraformls
    au!
    autocmd User lsp_setup call lsp#register_server({
          \   'name': 'terraform-ls',
          \   'cmd': {serverinfo->['terraform-ls', 'serve']},
          \   'allowlist': ['terraform'],
          \ })
  augroup END
endif
