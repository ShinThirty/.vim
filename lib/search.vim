vim9script

import './util.vim'

# Initiate search, prepare command using selected backend and context for the search
# Contexts are: word, selection, last search pattern
export def BuildSearchCommand(context: string, text: string, run_immediately: bool)
  # Choose search backend: grep, Rg, ...
  var backend = AskUserForSearchBackend()
  if empty(backend)
    return
  endif

  # Escape special characters
  var escaped_text = EscapeSearchText(text)

  # Grep/ripgrep args
  var args: list<string> = []

  # Search literally without regexp when context is 'word' or 'selection'
  if context ==# 'word' || context ==# 'selection' || context ==# 'search'
    add(args, '-F')
  endif

  # Use word boundaries when context is 'word'
  if context ==# 'word'
    add(args, '-w')
  endif

  # Compose ":GrepXX" command
  var search_command = ":\<C-u>" .. backend
  search_command ..= empty(args) ? ' ' : ' ' .. join(args, ' ') .. ' '
  search_command ..= '-- ' .. escaped_text

  # Run immediately or let user to review a command
  if run_immediately
    search_command ..= "\<CR>"
  endif

  # Set global mark to easily get back after we're done with a search
  normal! mG

  # Put actual command in a command line
  feedkeys(search_command, 'n')
enddef

# To be used as operatorfunc
export def SearchFromTextobj(type: string)
  var selection = util.GetSelectedText(type)
  BuildSearchCommand('selection', selection, false)
enddef

# Escape unsafe characters in a search text
def EscapeSearchText(text: string): string
  # Remove new lines (when several lines are visually selected)
  var result = substitute(text, '\n', '', 'g')

  # Escape backslashes
  result = escape(result, '\')

  # Put in double quotes
  result = escape(result, '"')
  result = empty(result) ? result : '"' .. result .. '"'

  return result
enddef

# Prompt user for search command
def AskUserForSearchBackend(): string
  var search_choice = confirm('Choose search method: ', "&Grep\n&Rgi\nRg&l", 1)
  return search_choice == 1 ? 'Grep'
    : search_choice == 2 ? 'Rgi'
    : search_choice == 3 ? 'Rgl'
    : ''
enddef

# Ripgrep search
export def SearchFzfRipgrep(query: string, fullscreen: number)
  var command_fmt = 'rg --column --line-number --no-heading --color=always --smart-case %s || true'
  var command = printf(command_fmt, query)
  call fzf#vim#grep(command, 1, fzf#vim#with_preview(), fullscreen)
enddef

# Ripgrep search, with instant query as you type. Fzf is used as a dummy
# selector, not as a fuzzy finder
export def SearchFzfRipgrepInstant(query: string, fullscreen: number)
  var text_to_search = match(query, '--') >= 0
    ? substitute(query, '\v.*--\s*', '', '')
    : query

  var command_fmt = 'rg --column --line-number --no-heading --color=always --smart-case %s || true'
  var initial_command = printf(command_fmt, query)
  var reload_command = (text_to_search != query)
    ? substitute(initial_command, '\V' .. text_to_search, '{q}', '')
    : printf(command_fmt, '{q}')
  var spec = {'options': ['--phony', '--query', substitute(text_to_search, '\v"(.+)"', '\1', ''), '--bind', 'change:reload:' .. reload_command]}
  call fzf#vim#grep(initial_command, 1, fzf#vim#with_preview(spec), fullscreen)
enddef

# Ripgrep search, but show only list of files (-l)
export def SearchFzfRipgrepListFiles(query: string, fullscreen: number)
  var text_to_search = match(query, '--') >= 0
    ? substitute(query, '\v.*--\s*', '', '')
    : query

  var command_search = 'rg --files-with-matches --no-messages --color=always --smart-case %s  || true'
  var command_preview = 'bat --style=numbers --color=always {} 2> /dev/null | rg --color always --colors "match:bg:yellow" --context 10 "%s"'
  call fzf#run(fzf#wrap({
    'source': printf(command_search, query),
    'options': ['+m', '--ansi', '--no-sort', '--preview', printf(command_preview, substitute(text_to_search, '\v"(.+)"', '\1', ''))]
  }, fullscreen))
enddef
