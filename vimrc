set encoding=utf-8
scriptencoding utf-8

" enable syntax highlighting
syntax enable

" ensure ftdetect et al work
filetype plugin indent on

set autoindent
set autoread                                                 " reload files when changed on disk, i.e. via `git checkout`
set background=dark
set backspace=2                                              " Fix broken backspace in some setups
set backupcopy=yes                                           " see :help crontab
set belloff+=ctrlg                                           " If Vim beeps during completion
set clipboard=unnamed                                        " yank and paste with the system clipboard
set cursorline
set directory-=.                                             " don't store swapfiles in the current directory
set expandtab                                                " expand tabs to spaces
set ignorecase                                               " case-insensitive search
set incsearch                                                " search as you type
set hidden
set laststatus=2                                             " always show statusline
set list                                                     " show trailing whitespace
set listchars=tab:▸\ ,trail:▫
set number                                                   " show line numbers
set ruler                                                    " show where you are
set scrolloff=3                                              " show context above/below cursorline
set shiftwidth=2                                             " normal mode indentation commands use 2 spaces
set showcmd
set smartcase                                                " case-sensitive search if any caps
set softtabstop=2                                            " insert mode tab and backspace use 2 spaces
set tabstop=8                                                " actual tabs occupy 8 characters
set updatetime=100
set wildignore=log/**,node_modules/**,target/**,tmp/**,*.rbc
set wildmenu                                                 " show a navigable menu for tab completion
set wildmode=longest,list,full

" Enable italic text
if &t_Co >= 256 || has('gui_running')
  let &t_8f="\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b="\<Esc>[48;2;%lu;%lu;%lum"
endif

" Use 24-bit true colors
if (has('termguicolors'))
  set termguicolors
endif

" Enable basic mouse behavior such as resizing buffers.
set mouse=a
if exists('$TMUX')  " Support resizing in tmux
  set ttymouse=xterm2
endif

" keyboard shortcuts
nnoremap <Space> <Nop>
let mapleader = ' '
nnoremap <leader><leader>v :source $MYVIMRC<CR>:exe ":echo 'Configuration is reloaded'"<CR>

" embedded terminal configurations
tnoremap <Esc> <C-\><C-N>
tnoremap <expr> <C-R> '<C-\><C-N>"'.nr2char(getchar()).'pi'

" makes highlighted yank persistent
let g:highlightedyank_highlight_duration = 1000

augroup ftdetect_general
  autocmd!

  " fdoc is yaml
  autocmd BufRead,BufNewFile *.fdoc set filetype=yaml

  " md is markdown
  autocmd BufRead,BufNewFile *.md set filetype=markdown
  autocmd BufRead,BufNewFile *.md set spell

  " gitconfig is gitconfig
  autocmd BufRead,BufNewFile gitconfig set filetype=gitconfig
augroup END

" don't copy the contents of an overwritten selection.
vnoremap p "_dP

" Change cursor shape in different modes
let &t_SI = "\<Esc>[6 q"
let &t_SR = "\<Esc>[4 q"
let &t_EI = "\<Esc>[2 q"
