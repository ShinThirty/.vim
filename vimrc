vim9script
# =============================================================================
# Minimal Vim Configuration - Fallback for when Neovim isn't available
# Primary Editor: Neovim
# Use this for: SSH, quick edits, git commits, emergency editing
# =============================================================================

set autoread                                                 # reload files when changed on disk, i.e. via `git checkout`
set backupcopy=yes                                           # see :help crontab
set directory-=.                                             # don't store swapfiles in the current directory

# Persistent undo (separate from nvim to avoid incompatible undo files)
const undo_dir = $HOME .. '/.cache/vim/undo'
if !isdirectory(undo_dir)
  mkdir(undo_dir, 'p')
endif
&undodir = undo_dir
set undofile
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
tnoremap <expr> <C-R> '<C-\><C-N>"' .. nr2char(getchar()) .. 'pi'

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
]

for plugin in disabled_built_ins
  g:['loaded_' .. plugin] = 1
endfor

# Bootstrap vim-plug
const data_dir = '~/.vim'
if empty(glob(data_dir .. '/autoload/plug.vim'))
  silent execute '!curl -fLo ' .. data_dir .. '/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
endif

# =============================================================================
# Minimal Plugin Set - Essentials Only
# =============================================================================
plug#begin()

# -------------------------------- Theme/UI --------------------------------- #
Plug 'sainnhe/gruvbox-material'
Plug 'itchyny/lightline.vim'         # Lighter/faster than vim-airline
Plug 'mengelbrecht/lightline-bufferline'

# ------------------------------- Navigation -------------------------------- #
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'justinmk/vim-dirvish'

# ----------------------------- Core Editing -------------------------------- #
Plug 'tpope/vim-sleuth'              # Auto-detect indentation
Plug 'tpope/vim-surround'            # cs, ds, ys for surround
Plug 'tpope/vim-repeat'              # . repeat for plugins
Plug 'tpope/vim-unimpaired'          # ]q, [q, etc.
Plug 'tpope/vim-abolish'             # Smart substitution
Plug 'tpope/vim-endwise'             # Auto-end structures
Plug 'cohama/lexima.vim'              # Auto-close brackets (maintained alternative to auto-pairs)
Plug 'junegunn/vim-easy-align'       # Alignment
Plug 'ntpeters/vim-better-whitespace' # Trailing whitespace

# ----------------------------- Text Objects -------------------------------- #
Plug 'wellle/targets.vim'            # Many text objects (arguments, separators, pairs, quotes)

# ---------------------------------- Git ------------------------------------ #
Plug 'tpope/vim-fugitive'            # Git wrapper
Plug 'mhinz/vim-signify'             # Git diff in gutter

# ------------------------------- Utilities --------------------------------- #
Plug 'mbbill/undotree'               # Undo tree visualization
Plug 'mhinz/vim-startify'            # Start screen
Plug 'tpope/vim-eunuch'              # Unix helpers (:Move, :Rename, etc.)

plug#end()

# Enable built-in comment plugin (gc/gcc)
packadd comment
# Enable built-in yank highlight (Vim 9.1.1228+)
packadd hlyank
