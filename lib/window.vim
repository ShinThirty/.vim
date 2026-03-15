vim9script

import './diff.vim'

# Smart quit window logic
export def QuitWindow()
  # When running as 'vimdiff' or 'vim -d', close both files and exit Vim
  if get(g:, 'is_started_as_vim_diff', 0)
    windo quit
    return
  endif

  # If current window is in diff mode, close all diff windows
  var diff_windows = diff.GetDiffWindows()
  if &diff && len(diff_windows) >= 2
    diffoff!
    diffoff!

    CloseEachWindow(diff_windows)
    return
  endif

  quit
enddef

# Close list of windows
def CloseEachWindow(windows: list<number>)
  # Reverse sort window numbers, start closing from the highest window number: 3,2,1
  # This is to ensure window numbers are not shifted while closing
  for w in sort(copy(windows), (a, b) => b - a)
    execute w .. 'wincmd c'
  endfor
enddef
