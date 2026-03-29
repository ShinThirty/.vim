vim9script
# Lightline (replaces vim-airline)
g:lightline = {
  'colorscheme': 'gruvbox_material',
  'separator': { 'left': "\ue0b0", 'right': "\ue0b2" },
  'subseparator': { 'left': "\ue0b1", 'right': "\ue0b3" },
  'tabline': {
    'left': [ [ 'buffers' ] ],
    'right': [ [ 'tabcount' ] ],
  },
  'component_expand': {
    'buffers': 'lightline#bufferline#buffers',
  },
  'component_type': {
    'buffers': 'tabsel',
  },
  'active': {
    'left': [ [ 'mode', 'paste' ],
              [ 'gitbranch', 'gitstats', 'readonly', 'filename', 'modified' ] ]
  },
  'component': {
    'tabcount': '%{tabpagenr()} / %{tabpagenr("$")}',
  },
  'component_function': {
    'gitbranch': 'FugitiveHead',
    'gitstats': 'GitStats',
  },
}
set showtabline=2

def g:GitStats(): string
  var [added, modified, removed] = sy#repo#get_stats()
  if added == -1
    return ''
  endif
  var parts: list<string>
  if added > 0
    add(parts, '+' .. added)
  endif
  if modified > 0
    add(parts, '~' .. modified)
  endif
  if removed > 0
    add(parts, '-' .. removed)
  endif
  return join(parts, ' ')
enddef
