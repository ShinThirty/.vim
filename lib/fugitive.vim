vim9script

# Find fugitive status window and return its number
export def GetStatusWindow(): number
  for winnr in range(1, winnr('$'))
    if getbufvar(winbufnr(winnr), 'fugitive_type') ==? 'index'
      return winnr
    endif
  endfor
  return -1
enddef

# Collapse and expand status window whenever some action is taken in it,
# like viewing diff, or making a commit
export def OnStatusBufferEnterOrLeave(isEnter: bool)
  var fug_status_window = GetStatusWindow()
  if fug_status_window != -1
    if isEnter
      # When entering, resize status window to equal width and height
      execute fug_status_window .. ' wincmd w'
      execute 'wincmd ='
    elseif winnr('$') > 1
      # When leaving, collapse status window
      execute fug_status_window .. ' wincmd w'
      execute 'resize 0'
      execute 'wincmd p'
    endif
  endif
enddef
