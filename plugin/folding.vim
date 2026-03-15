vim9script

if exists('g:__loaded_folding')
  finish
endif
g:__loaded_folding = 1

set foldenable
set foldlevelstart=99
set foldlevel=99
set foldcolumn=1

# What triggers automatic fold opening
set foldopen-=block
set foldopen-=hor

# Use [z and ]z to navigate to start/end of the fold
# Use zj and zk to navigate to neighbooring folds
# Use zJ and zK to navigate to prev/next opened fold
# https://stackoverflow.com/questions/9403098/is-it-possible-to-jump-to-closed-folds-in-vim
nnoremap <silent> zJ <ScriptCmd>NextOpenedFold('j')<CR>
nnoremap <silent> zK <ScriptCmd>NextOpenedFold('k')<CR>

def NextOpenedFold(dir: string)
  var cmd = 'norm!z' .. dir
  var view = winsaveview()
  var [l0, l, open] = [0, view.lnum, 0]
  while l != l0 && !open
    exe cmd
    [l0, l] = [l, line('.')]
    open = foldclosed(l) < 0
  endwhile
  if !open
    winrestview(view)
  endif
enddef

# Close all folds except the one under the cursor, and center the screen
nnoremap <silent> <leader>z zMzvzz

# Toggle folding in the current buffer
nnoremap <silent> <leader>tz :setlocal foldenable!<CR>
