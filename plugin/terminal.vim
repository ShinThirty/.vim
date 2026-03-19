vim9script

if exists('g:__loaded_terminal')
  finish
endif
g:__loaded_terminal = 1

var term_bufnr = -1

def ToggleTerminal()
  if term_bufnr != -1 && bufexists(term_bufnr)
    var term_winid = bufwinid(term_bufnr)
    if term_winid != -1
      win_gotoid(term_winid)
      hide
    else
      execute 'botright sbuffer ' .. term_bufnr
      resize 15
    endif
  else
    botright terminal
    resize 15
    term_bufnr = bufnr()
    setlocal nobuflisted
  endif
enddef

nnoremap <silent> <leader>x <ScriptCmd>ToggleTerminal()<CR>
tnoremap <silent> <leader>x <C-\><C-N><ScriptCmd>ToggleTerminal()<CR>
