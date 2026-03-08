vim9script
# Lightline (replaces vim-airline)
g:lightline = {
  'colorscheme': 'gruvbox',
  'separator': { 'left': "\ue0b0", 'right': "\ue0b2" },
  'subseparator': { 'left': "\ue0b1", 'right': "\ue0b3" },
  'active': {
    'left': [ [ 'mode', 'paste' ],
              [ 'gitbranch', 'readonly', 'filename', 'modified' ] ]
  },
  'component_function': {
    'gitbranch': 'FugitiveHead'
  },
}
