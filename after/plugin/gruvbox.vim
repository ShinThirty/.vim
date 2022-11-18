packadd! gruvbox

nnoremap <silent><leader>l :call gruvbox#hls_hide()<CR>

nnoremap * :let @/ = ""<CR>:call gruvbox#hls_show()<CR>*
nnoremap # :let @/ = ""<CR>:call gruvbox#hls_show()<CR>#
nnoremap g* :let @/ = ""<CR>:call gruvbox#hls_show()<CR>g*
nnoremap g# :let @/ = ""<CR>:call gruvbox#hls_show()<CR>g#
nnoremap / :let @/ = ""<CR>:call gruvbox#hls_show()<CR>/
nnoremap ? :let @/ = ""<CR>:call gruvbox#hls_show()<CR>?

" colorscheme
let g:gruvbox_contrast_dark = 'hard'
let g:gruvbox_italic = 1
colorscheme gruvbox
