vim9script

if exists('g:__loaded_window')
  finish
endif
g:__loaded_window = 1

import '../lib/window.vim'

# Navigate between windows with <C-arrow>
nnoremap <silent> <C-h> :wincmd h<CR>
nnoremap <silent> <C-j> :wincmd j<CR>
nnoremap <silent> <C-k> :wincmd k<CR>
nnoremap <silent> <C-l> :wincmd l<CR>
inoremap <C-h> <C-\><C-N><C-w>h
inoremap <C-j> <C-\><C-N><C-w>j
inoremap <C-k> <C-\><C-N><C-w>k
inoremap <C-l> <C-\><C-N><C-w>l
tnoremap <C-h> <C-\><C-N><C-w>h
tnoremap <C-j> <C-\><C-N><C-w>j
tnoremap <C-k> <C-\><C-N><C-w>k
tnoremap <C-l> <C-\><C-N><C-w>l

# Use <Bslash> instead of <C-w>, which is tough to type
nmap <Bslash> <C-w>

# Maximize split
# Use '<C-w>=' to make window sizes equal back
nnoremap <C-w><Bslash> <C-w>_<C-w>\|

# Resize windows
# in steps greater than just 1 column at a time
const RESIZE_FACTOR = 1.2
nnoremap <C-w>> <ScriptCmd>execute "vert resize " .. float2nr(round(winwidth(0) * RESIZE_FACTOR))<CR>
nnoremap <C-w>< <ScriptCmd>execute "vert resize " .. float2nr(round(winwidth(0) * 1 / RESIZE_FACTOR))<CR>
nnoremap <C-w>+ <ScriptCmd>execute "resize " .. float2nr(round(winheight(0) * RESIZE_FACTOR))<CR>
nnoremap <C-w>- <ScriptCmd>execute "resize " .. float2nr(round(winheight(0) * 1 / RESIZE_FACTOR))<CR>

# Smart quit window function
command QuitWindow window.QuitWindow()
nnoremap <silent> <C-w>q :QuitWindow<CR>

# Quit all windows, exit Vim
nnoremap <silent> <leader>Q :confirm qall<CR>

# Close all readonly buffers with just a "q" keystroke, otherwise "q" is used to record macros in a normal mode
nnoremap <silent> <expr> q &readonly ? ":quit\<CR>" : "q"

augroup aug_window_management
  au!

  # Make all windows of equal size on Vim resize
  au VimResized * wincmd =
augroup END
