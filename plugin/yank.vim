vim9script

if exists('g:__loaded_yank')
  finish
endif
g:__loaded_yank = 1

# Yank highlight duration in ms, for the built-in hlyank (packadd in vimrc)
g:hlyank_duration = 1000

# Clipboard. Where vim has none of its own (Arch's vim), yanks go to the terminal
# as OSC 52, which kitty takes and tmux passes on (set-clipboard on). Copy only,
# with no check of the terminal first; paste with the terminal's own paste
if has('clipboard')
  set clipboard=unnamed
  if has('unnamedplus')
    set clipboard+=unnamedplus
  endif
elseif has('clipboard_provider')
  g:osc52_force_avail = 1
  g:osc52_disable_paste = 1
  packadd osc52
  set clipmethod+=osc52
  # The + register, which OSC 52 sends as the clipboard (* is the primary selection)
  set clipboard=unnamedplus
endif

# Normalize Y behavior to yank till the end of line
nnoremap Y y$
