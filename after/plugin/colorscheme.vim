set background=dark

packadd! gruvbox

" Make sign column look like line number column
let g:gruvbox_sign_column = 'dark0_hard'

" Use a bit darker background color
let g:gruvbox_contrast_dark = 'hard'

" Enables italic text
let g:gruvbox_italic = 1

" Apply a particular color scheme
" This triggers 'autocmd ColorScheme' and sourcing of 'after/colors/{scheme}.vim'
colorscheme gruvbox
