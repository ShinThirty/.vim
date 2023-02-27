vim9script

set autoread                                                 # reload files when changed on disk, i.e. via `git checkout`
set backupcopy=yes                                           # see :help crontab
set directory-=.                                             # don't store swapfiles in the current directory
set laststatus=2                                             # always show statusline
set ruler                                                    # show where you are
set showcmd

# Enable basic mouse behavior such as resizing buffers.
set mouse=a
if exists('$TMUX')  # Support resizing in tmux
  set ttymouse=xterm2
endif

# keyboard shortcuts
nnoremap <Space> <Nop>
g:mapleader = ' '
nnoremap <leader><leader>v :source $MYVIMRC<CR>:exe ":echo 'Configuration is reloaded'"<CR>

# embedded terminal configurations
tnoremap <Esc> <C-\><C-N>
tnoremap <expr> <C-R> '<C-\><C-N>"'.nr2char(getchar()).'pi'

augroup ftdetect_general
  autocmd!

  # fdoc is yaml
  autocmd BufRead,BufNewFile *.fdoc set filetype=yaml

  # md is markdown
  autocmd BufRead,BufNewFile *.md set filetype=markdown
  autocmd BufRead,BufNewFile *.md set spell

  # gitconfig is gitconfig
  autocmd BufRead,BufNewFile gitconfig set filetype=gitconfig
augroup END

# Change cursor shape in different modes
&t_SI = "\<Esc>[6 q"
&t_SR = "\<Esc>[4 q"
&t_EI = "\<Esc>[2 q"

# Disable builtin vim plugins
const disabled_built_ins = [
  'netrw',
  'netrwPlugin',
  'netrwSettings',
  'netrwFileHandlers',
  'gzip',
  'zip',
  'zipPlugin',
  'tar',
  'tarPlugin',
  'getscript',
  'getscriptPlugin',
  'vimball',
  'vimballPlugin',
  '2html_plugin',
  'logipat',
  'rrhelper',
  'matchit',
]

for plugin in disabled_built_ins
  g:['loaded_' .. plugin] = 1
endfor

# Bootstrap vim-plug
const data_dir = '~/.vim'
if empty(glob(data_dir .. '/autoload/plug.vim'))
  silent execute '!curl -fLo ' .. data_dir .. '/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
endif

# Declare plugins
plug#begin()

Plug 'morhetz/gruvbox'

Plug 'RRethy/vim-illuminate'
Plug 'edkolev/tmuxline.vim', { 'on': 'Tmuxline' }
Plug 'inkarkat/vim-CursorLineCurrentWindow'
Plug 'justinmk/vim-dirvish'
Plug 'liuchengxu/vista.vim'
Plug 'machakann/vim-highlightedyank'
Plug 'mbbill/undotree'
Plug 'mhinz/vim-startify'
Plug 'tpope/vim-eunuch'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

Plug 'junegunn/goyo.vim'
Plug 'junegunn/limelight.vim'

Plug 'airblade/vim-rooter'
Plug 'tpope/vim-obsession'

Plug 'AndrewRadev/splitjoin.vim'
Plug 'chaoren/vim-wordmotion'
Plug 'haya14busa/vim-asterisk'
Plug 'junegunn/vim-easy-align'
Plug 'ntpeters/vim-better-whitespace'
Plug 'svermeulen/vim-subversive'
Plug 'svermeulen/vim-yoink'
Plug 'tommcdo/vim-exchange'
Plug 'tpope/vim-abolish'
Plug 'tpope/vim-capslock'
Plug 'tpope/vim-characterize'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-endwise'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-speeddating'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-unimpaired'

Plug 'chrisbra/csv.vim', { 'for': 'csv' }
Plug 'fatih/vim-go', { 'for': 'go' }
Plug 'sheerun/vim-polyglot'
Plug 'uiiaoo/java-syntax.vim', { 'for': 'java' }

Plug 'kana/vim-textobj-user'
Plug 'Julian/vim-textobj-variable-segment'
Plug 'adolenc/vim-textobj-toplevel'
Plug 'deathlyfrantic/vim-textobj-blanklines'
Plug 'idbrii/textobj-word-column.vim'
Plug 'jceb/vim-textobj-uri'
Plug 'kana/vim-textobj-datetime'
Plug 'kana/vim-textobj-diff'
Plug 'kana/vim-textobj-entire'
Plug 'kana/vim-textobj-indent'
Plug 'kana/vim-textobj-lastpat'
Plug 'kana/vim-textobj-line'
Plug 'preservim/vim-textobj-quote'
Plug 'preservim/vim-textobj-sentence'
Plug 'rsrchboy/vim-textobj-heredocs'
Plug 'saaguero/vim-textobj-pastedtext'
Plug 'saihoooooooo/vim-textobj-space'
Plug 'sgur/vim-textobj-parameter'
Plug 'somini/vim-textobj-fold'
Plug 'thinca/vim-textobj-between'
Plug 'whatyouhide/vim-textobj-xmlattr'

Plug 'rhysd/vim-healthcheck'

Plug 'mhinz/vim-signify'
Plug 'rbong/vim-flog', { 'on': 'Flog' }
Plug 'samoshkin/vim-mergetool'
Plug 'tpope/vim-fugitive'

Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'pbogut/fzf-mru.vim'

Plug 'Raimondi/delimitMate'
Plug 'andymass/vim-matchup'
Plug 'rhysd/clever-f.vim'
Plug 'romainl/vim-qf'

Plug 'prabirshrestha/vim-lsp', _#util#loadWhen(!&diff)
Plug 'honza/vim-snippets', _#util#loadWhen(!&diff)
Plug 'SirVer/ultisnips', _#util#loadWhen(!&diff)
Plug 'thomasfaingnaert/vim-lsp-snippets', _#util#loadWhen(!&diff)
Plug 'thomasfaingnaert/vim-lsp-ultisnips', _#util#loadWhen(!&diff)
Plug 'dense-analysis/ale', _#util#loadWhen(!&diff)
Plug 'rhysd/vim-lsp-ale', _#util#loadWhen(!&diff)

Plug 'prabirshrestha/asyncomplete.vim', _#util#loadWhen(!&diff)
Plug 'hiterm/asyncomplete-look', _#util#loadWhen(!&diff)
Plug 'prabirshrestha/asyncomplete-buffer.vim', _#util#loadWhen(!&diff)
Plug 'prabirshrestha/asyncomplete-emoji.vim', _#util#loadWhen(!&diff)
Plug 'prabirshrestha/asyncomplete-file.vim', _#util#loadWhen(!&diff)
Plug 'prabirshrestha/asyncomplete-lsp.vim', _#util#loadWhen(!&diff)
Plug 'prabirshrestha/asyncomplete-ultisnips.vim', _#util#loadWhen(!&diff)

Plug 'dstein64/vim-startuptime', { 'on': 'StartupTime' }

# Always load the vim-devicons as the very last one
Plug 'ryanoasis/vim-devicons'

plug#end()
