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

" basedpyright
if executable('basedpyright-langserver')
  augroup lsp_register_basedpyright
    autocmd!
    autocmd User lsp_setup call lsp#register_server({
          \   'name': 'basedpyright',
          \   'cmd': {server_info->['basedpyright-langserver', '--stdio']},
          \   'allowlist': ['python'],
          \   'workspace_config': {
          \     'basedpyright': {
          \       'analysis': {
          \         'autoSearchPaths': v:true,
          \         'diagnosticMode': 'openFilesOnly',
          \         'useLibraryCodeForTypes': v:true,
          \       },
          \     },
          \   },
          \ })
  augroup END
endif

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

" clangd
if executable('clangd')
  augroup lsp_register_clangd
    autocmd!
    autocmd User lsp_setup call lsp#register_server({
          \   'name': 'clangd',
          \   'cmd': {server_info->['clangd']},
          \   'allowlist': ['c', 'cpp', 'objc', 'objcpp', 'cuda'],
          \ })
  augroup END

  function! s:handle_document_switch_source_header(ctx, server, type, has_extension, data) abort "ctx = {counter, list, last_command_id}
    if a:ctx['last_command_id'] != lsp#_last_command()
      return
    endif

    if lsp#client#is_error(a:data['response']) || !has_key(a:data['response'], 'result')
      call lsp#utils#error('Failed to retrieve '. a:type . ' for ' . a:server . ': ' . lsp#client#error_message(a:data['response']))
      return
    elseif type(a:data['response']['result']) !=# v:t_string
      call lsp#utils#error('No switchable header file found')
      return
    endif
    let a:ctx['list'] = a:ctx['list'] + [lsp#utils#uri_to_path(a:data['response']['result'])]

    if a:ctx['counter'] == a:has_extension
      if empty(a:ctx['list'])
        call lsp#utils#error('No ' . a:type .' found')
      else
        call lsp#utils#tagstack#_update()

        let l:loc = {
            \ 'filename': a:ctx['list'][0],
            \ 'lnum': 0,
            \ 'col': 0,
            \ }

        call lsp#utils#location#_open_vim_list_item(l:loc, '')
        echo 'Retrieved ' . a:type
        redraw
      endif
    endif
  endfunction

  function! s:document_switch_source_header() abort
    let l:servers = lsp#get_whitelisted_servers()

    let l:has_extension = 0
    for l:server in l:servers
      if stridx(l:server, 'clangd') != -1
        let l:has_extension += 1
      endif
    endfor

    call setqflist([])

    if l:has_extension == 0
      call lsp#utils#error('Switching between source/header not supported for '.&filetype)
      return
    endif

    let l:command_id = lsp#_new_command()
    let l:ctx = { 'counter': l:has_extension, 'list':[], 'last_command_id': l:command_id }
    for l:server in l:servers
      if stridx(l:server, 'clangd') == -1
        continue
      endif

      call lsp#send_request(l:server, {
        \ 'method': 'textDocument/switchSourceHeader',
        \ 'params': {
        \   'uri': lsp#utils#get_buffer_uri(),
        \ },
        \ 'on_notification': function('s:handle_document_switch_source_header', [l:ctx, l:server, 'header/source', l:has_extension]),
        \ })
    endfor

    echo 'Switching between source/header ...'
  endfunction

  function! s:on_lsp_buffer_enabled() abort
    command! -buffer LspDocumentSwitchSourceHeader call <SID>document_switch_source_header()
    nnoremap <buffer> <plug>(lsp-switch-source-header) :<c-u>call <SID>document_switch_source_header()<cr>
  endfunction

  augroup lsp_install_clangd
    au!
    autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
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

" vscode-json-language-server
if executable('vscode-json-language-server')
  augroup lsp_register_vscode-json-language-server
    au!
    autocmd User lsp_setup call lsp#register_server({
          \   'name': 'vscode-json-language-server',
          \   'cmd': {serverinfo->['vscode-json-language-server', '--stdio']},
          \   'initialization_options': {'provideFormatter': v:true},
          \   'allowlist': ['json', 'jsonc'],
          \ })
  augroup END
endif
