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
              [ 'gitbranch', 'readonly', 'filename', 'modified' ] ]
  },
  'component': {
    'tabcount': '%{tabpagenr()} / %{tabpagenr("$")}',
  },
  'component_function': {
    'gitbranch': 'FugitiveHead'
  },
}
set showtabline=2
