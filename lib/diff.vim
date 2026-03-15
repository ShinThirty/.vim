vim9script

export def GetDiffWindows(): list<number>
  return filter(range(1, winnr('$')), (_, val) => getwinvar(val, '&diff'))
enddef

# In diff mode:
# - Disable syntax highlighting
# - Disable spell checking
export def DetectDiffMode(timer: number)
  # Finish earlier when inside terminal or popup, because changing windows is not allowed
  if index(['popup', 'terminal'], &buftype) != -1
    return
  endif

  # Find if there're any windows in a diff mode
  var diff_windows = filter(
    GetDiffWindows(),
    (_, win) => getwinvar(win, '_diff_mode_already_checked') != 1)

  # Iterate over diff windows and disable syntax
  # ownsyntax, disable syntax only for that particular window, rather than a buffer
  # also, it disables spellchecking
  if !empty(diff_windows)
    for w in diff_windows
      win_execute(win_getid(w), 'ownsyntax off')
      win_execute(win_getid(w), 'w:_diff_mode_already_checked = 1')
    endfor
  endif
enddef
