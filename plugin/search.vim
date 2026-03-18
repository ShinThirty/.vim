vim9script

if exists('g:__loaded_search')
  finish
endif
g:__loaded_search = 1

import '../lib/search.vim'

# Case sensitivity
set ignorecase
set smartcase

# Do not highlight search results by default
# Enable incremental searching
# Stop when reaching last match, don't start over
set nohlsearch
set incsearch
set wrapscan

# Use /g flag for substitute command by default
set gdefault

# Print total search matches count for last search
nnoremap <silent> g? <ScriptCmd>PrintSearchTotalCount()<CR>

# Toggle search highlighting
nnoremap <silent> <leader>th :set hlsearch!<cr>

# Shortcuts for substitute as ex command
nnoremap <C-s> :%s/
vnoremap <C-s> :s/

# Choose grep backend, use ripgrep if available
if executable('rg')
  set grepprg=rg\ --vimgrep\ --no-heading\ --smart-case\ --hidden\ --follow
  set grepformat=%f:%l:%c:%m
else
  set grepprg=grep\ -n\ --with-filename\ -I\ -R
  set grepformat=%f:%l:%m
endif

# Search commands including native :grep
command! -nargs=+ -complete=custom,RipgrepArgs Grep  grep <args> | redraw!
command! -nargs=+ -complete=custom,RipgrepArgs -bang Rg search.SearchFzfRipgrep(<q-args>, <bang>0)
command! -nargs=* -complete=custom,RipgrepArgs -bang Rgi search.SearchFzfRipgrepInstant(<q-args>, <bang>0)
command! -nargs=+ -complete=custom,RipgrepArgs -bang Rgl search.SearchFzfRipgrepListFiles(<q-args>, <bang>0)

# Search all TODOs, FIXMEs, BUGs (project wide or in current file)
command! -nargs=* Todos silent grep --word-regexp -e 'TODO' -e 'FIXME' -e 'BUG' | redraw!
command! -nargs=* BTodos silent grep --word-regexp -e 'TODO' -e 'FIXME' -e 'BUG' % | redraw!

# Command line suggestions of ripgrep args
def RipgrepArgs(..._: list<any>): string
  var arglist = ['-S', '--smartcase', '-i', '--ignorecase', '-w', '--word-regexp',
        '-e', '--regex', '-u', '--skip-vcs-ignores', '-t', '--extension',
        '-F', '--fixed-strings']
  return join(arglist, "\n")
enddef

# Wrapper for operatorfunc (needs to be accessible from script context)
def SearchFromTextobj(type: string)
  search.SearchFromTextobj(type)
enddef

# <leader>/{motion}, use motion to select text to search
nnoremap <silent> <leader>/ <ScriptCmd>&operatorfunc = SearchFromTextobj<CR>g@
# Search for visual selection
xnoremap <silent> <leader>/ <ScriptCmd>search.SearchFromTextobj(visualmode())<CR>
# Search for word under the cursor
nnoremap <silent> <leader>/w <ScriptCmd>search.BuildSearchCommand("word", expand('<cword>'), false)<CR>
# Search for WORD under the cursor
nnoremap <silent> <leader>/W <ScriptCmd>search.BuildSearchCommand("word", expand('<cWORD>'), false)<CR>
# Repeat buffer-local search project-wide
nnoremap <silent> <leader>// <ScriptCmd>search.BuildSearchCommand("search", @/, false)<CR>
# Get back to the location before the search started
nnoremap <silent> <leader>? `G

# Start instant search with ripgrep right away without any prompts
nnoremap <silent> g/ :exe "norm mG" <bar> Rgi<CR>

augroup aug_search
  autocmd!

  # Detect when search command line is entered and left
  # Inspired by https://github.com/google/vim-searchindex
  autocmd CmdlineEnter /,\? OnSearchCmdlineFocus(true)
  autocmd CmdlineLeave /,\? OnSearchCmdlineFocus(false)

  # Detect when search command window is entered
  autocmd CmdwinEnter * {
      if getcmdwintype() =~ '[/?]'
        silent! nmap <buffer> <CR> <CR><Plug>OnSearchCompleted
      endif
    }
augroup END

def OnSearchCmdlineFocus(enter: bool)
  if enter
    # Turn on hlsearch to highlight all matches during incremental search
    set hlsearch

    # Detect when search is triggered by hooking into <CR>
    cmap <expr> <CR> "\<CR>" .. (getcmdtype() =~ '[/?]' ? "<Plug>OnSearchCompleted" : "")
  else
    # On cmdline leave, rollback all changes and mappings
    set nohlsearch

    cunmap <CR>
  endif
enddef

# Define OnSearchCompleted hook
noremap  <Plug>OnSearchCompleted <Nop>
nnoremap <silent> <Plug>OnSearchCompleted <ScriptCmd>OnSearchCompleted()<CR>

def OnSearchCompleted()
  # Open folds in the matches lines
  # foldopen+=search causes search commands to open folds in the matched line
  # - but it doesn't work in mappings. Hence, we just open the folds here.
  if &foldopen =~# 'search'
    normal! zv
  endif

  # Recenter screen for any kind of search (same as we do for n/N shortcuts)
  normal! zz

  # Print total search matches count
  PrintSearchTotalCount()
enddef

def PrintSearchTotalCount()
  # Detect search direction
  var search_dir = v:searchforward ? '/' : '?'

  # Remember cursor position
  var pos = getpos('.')

  # Remember start and end marks of last change/yank
  var saved_marks = [getpos("'["), getpos("']")]

  try
    # Execute "%s///gn" command to capture match count for the last search pattern
    var output = execute('silent! keepjumps %s///gne')

    # Extract only match count from string like "X matches on Y lines"
    var match_count = str2nr(matchstr(output, '\d\+'))

    # Compose message like 'X matches for /pattern'
    var msg = match_count .. ' matches for ' .. search_dir .. @/

    # Flush any delayed screen updates before printing 'msg'.
    # See ':h :echo-redraw'.
    redraw | echom msg
  finally
    # Restore [ and ] marks
    setpos("'[", saved_marks[0])
    setpos("']", saved_marks[1])

    # Restore cursor position
    setpos('.', pos)
  endtry
enddef
