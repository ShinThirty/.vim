vim9script
# Lightline (replaces vim-airline)
g:lightline = {
  'colorscheme': 'gruvbox',
  'active': {
    'left': [ [ 'mode', 'paste' ],
              [ 'gitbranch', 'readonly', 'filename', 'modified' ] ]
  },
  'component_function': {
    'gitbranch': 'FugitiveHead'
  },
}
