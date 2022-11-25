" Lsp server on attach function
function! _#lsp#on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete
  setlocal signcolumn=yes
  if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif
  nmap <buffer> <leader>ca <Plug>(lsp-code-action)
  xmap <buffer> <leader>ca <Plug>(lsp-code-action)
  nmap <buffer> <leader>cl <Plug>(lsp-code-lens)
  nmap <buffer> gd <Plug>(lsp-peek-definition)
  nmap <buffer> gD <Plug>(lsp-definition)
  nmap <buffer> <leader><leader>f <Plug>(lsp-document-format)
  xmap <buffer> <leader><leader>f <Plug>(lsp-document-range-format)
  nmap <buffer> <leader>dcs <Plug>(lsp-document-symbol)
  nmap <buffer> K <Plug>(lsp-hover)
  nmap <buffer> <leader>gi <Plug>(lsp-implementation)
  nmap <buffer> <leader>gh <Plug>(lsp-references)
  nmap <buffer> <leader><leader>r <Plug>(lsp-rename)
  nmap <buffer> <leader><leader>h <Plug>(lsp-signature-help)
  nmap <buffer> <leader>wss <Plug>(lsp-workspace-symbol)
  nnoremap <buffer> <expr><c-d> lsp#scroll(+4)
  nnoremap <buffer> <expr><c-u> lsp#scroll(-4)
endfunction
