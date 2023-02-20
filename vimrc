vim9script

# enable syntax highlighting
syntax enable

# ensure ftdetect et al work
filetype plugin indent on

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
