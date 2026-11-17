vim9script

if exists('g:__loaded_diff')
  finish
endif
g:__loaded_diff = 1

import '../lib/diff.vim'

# Added to the defaults (internal, filler, closeoff, indent-heuristic, inline:char):
# vertical splits, 5 lines of context, and git's patience algorithm
set diffopt+=vertical,context:5,foldcolumn:1,algorithm:patience

# Detect if vim is started as a 'git difftool' (e.g. vim -d, vimdiff)
if &diff
  g:is_started_as_vim_diff = 1
endif

# Change :diffsplit command to open diff in new tab
cnoreabbrev <expr> diffsplit getcmdtype() == ":" && getcmdline() == 'diffsplit' ? 'tab split \| diffsplit' : 'diffsplit'

augroup aug_diffs
  au!

  # Inspect whether some windows are in diff mode, and tweak them
  # Run after a delay to make sure '&diff' option is already set by Vim
  au WinEnter,BufEnter * timer_start(50, diff.DetectDiffMode)

  # Highlight VCS conflict markers (<<<<<<<, =======, >>>>>>>)
  au VimEnter,WinEnter * {
      if !exists('w:_vsc_conflict_marker_match')
        w:_vsc_conflict_marker_match = matchadd('ErrorMsg', '^\(<\|=\||\|>\)\{7\}\([^=].\+\)\?$')
      endif
    }
augroup END
