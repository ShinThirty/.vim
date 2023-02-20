vim9script

# let airline use powerline fonts
g:airline_powerline_fonts = 1

# load extensions at opt-in basis
var airline_extension_list: list<string> = [
  'branch',
  'capslock',
  'dirvish',
  'fugitiveline',
  'fzf',
  'hunks',
  'keymap',
  'obsession',
  'po',
  'quickfix',
  'searchcount',
  'tabline',
  'term',
  'undotree',
  'vista',
  'whitespace',
  'wordcount'
]
if &diff == false
  airline_extension_list = airline_extension_list->add('ale')
  if &filetype == 'csv'
    airline_extension_list = airline_extension_list->add('csv')
  endif
endif
g:airline_extensions = airline_extension_list
