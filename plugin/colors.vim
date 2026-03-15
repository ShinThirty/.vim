vim9script
# Run 'after/colors/{colorscheme}.vim' for color scheme configuration
# This file would run after 'colorscheme <scheme>' command
augroup colorscheme_user
  autocmd!
  autocmd ColorScheme * execute 'runtime after/colors/' .. expand('<amatch>') .. '.vim'
augroup END

# Enable italic text
if str2nr(&t_Co) >= 256 || has('gui_running')
  &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
endif

# Use 24-bit true colors
if has('termguicolors')
  set termguicolors
endif

if &term =~? '256color'
  # disable Background Color Erase (BCE) so that color schemes
  # render properly when inside 256-color tmux and GNU screen.
  # see also http://snk.tuxfamily.org/log/vim-256color-bce.html
  set t_ut=
endif

# Gruvbox-material theme
set background=dark
g:gruvbox_material_background = 'hard'
g:gruvbox_material_palette = 'original'
g:gruvbox_material_enable_italic = 1
colorscheme gruvbox-material
