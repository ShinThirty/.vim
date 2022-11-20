packadd! gruvbox

nnoremap <silent><leader>l :call gruvbox#hls_hide()<CR>

nnoremap * :let @/ = ""<CR>:call gruvbox#hls_show()<CR>*
nnoremap # :let @/ = ""<CR>:call gruvbox#hls_show()<CR>#
nnoremap g* :let @/ = ""<CR>:call gruvbox#hls_show()<CR>g*
nnoremap g# :let @/ = ""<CR>:call gruvbox#hls_show()<CR>g#
nnoremap / :let @/ = ""<CR>:call gruvbox#hls_show()<CR>/
nnoremap ? :let @/ = ""<CR>:call gruvbox#hls_show()<CR>?

" Colorscheme
let g:gruvbox_contrast_dark = 'hard'
let g:gruvbox_italic = 1
colorscheme gruvbox

" Change highlight groups for diff mode
hi! clear DiffChange
hi! clear DiffText
hi! clear DiffAdd
hi! clear DiffDelete

" Do not highlight changed line, highlight only changed text within a line
hi! link DiffChange NONE
hi! DiffText ctermbg=208 guibg=#fe8019 ctermfg=233 guifg=#141617
hi! DiffAdd ctermfg=108 guifg=#8ec07c
hi! DiffDelete ctermfg=167 guifg=#fb4934 guibg=#141617 ctermbg=233

if has('terminal') && has('termguicolors') && &t_Co >= 256
      " Override terminal colorscheme by providing mapping for 16 basic ANSI colors
      " Theme: gruvbox
      let g:terminal_ansi_colors = [
                        \ '#1d2021',
                        \ '#cc241d',
                        \ '#98971a',
                        \ '#d79921',
                        \ '#458588',
                        \ '#b16286',
                        \ '#689d6a',
                        \ '#a89984',
                        \ '#928374',
                        \ '#fb4934',
                        \ '#b8bb26',
                        \ '#fabd2f',
                        \ '#83a598',
                        \ '#d3869b',
                        \ '#8ec07c',
                        \ '#ebdbb2']
endif

" Customize fzf colors to match your color scheme
" - fzf#wrap translates this to a set of `--color` options
let g:fzf_colors =
                  \ { 'fg':      ['fg', 'Normal'],
                  \ 'preview-bg': ['bg', 'TerminalArgonaut'],
                  \ 'bg':      ['bg', 'Normal'],
                  \ 'hl':      ['fg', 'Comment'],
                  \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
                  \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
                  \ 'hl+':     ['fg', 'Statement'],
                  \ 'info':    ['fg', 'PreProc'],
                  \ 'border':  ['fg', 'Ignore'],
                  \ 'prompt':  ['fg', 'Conditional'],
                  \ 'pointer': ['fg', 'Exception'],
                  \ 'marker':  ['fg', 'Keyword'],
                  \ 'spinner': ['fg', 'Label'],
                  \ 'header':  ['fg', 'Comment'] }
