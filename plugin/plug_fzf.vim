vim9script

if exists('g:__loaded_plug_fzf_vim')
  finish
endif
g:__loaded_plug_fzf_vim = 1

# Use vim window popup
g:fzf_layout = { 'window': { 'width': 1, 'height': 0.8, 'yoffset': 0, 'border': 'bottom' } }

$FZF_DEFAULT_OPTS = '--layout=reverse --preview-window="noborder:wrap" --info=inline --multi --bind="f2:toggle-preview,ctrl-w:toggle-preview-wrap,ctrl-d:half-page-down,ctrl-u:half-page-up,ctrl-l:clear-query"'

# Ctrl-q allows to select multiple elements an open them in quick list
g:fzf_action = {
  'ctrl-t': 'tab split',
  'ctrl-s': 'split',
  'ctrl-v': 'vsplit'
}

# Prefix all fzf.vim exported commands with "Fzf"
g:fzf_command_prefix = 'Fzf'

# [Buffers] Jump to the existing window if possible
g:fzf_buffers_jump = 1

# Preview window options
g:fzf_preview_window = ['right:50%:wrap']

# Enable per-command history.
# CTRL-N and CTRL-P will be automatically bound to next-history and
# previous-history instead of down and up. If you don't like the change,
# explicitly bind the keys to down and up in your $FZF_DEFAULT_OPTS.
g:fzf_history_dir = '~/.local/share/fzf-history'

# File path completion in Insert mode using fzf
# Enhance native <C-x> insert mode completion
imap <c-x><c-k> <plug>(fzf-complete-word)
imap <c-x><c-f> <plug>(fzf-complete-path)
imap <c-x><c-l> <plug>(fzf-complete-buffer-line)

# Mappings
nnoremap <silent> <leader>ff :FzfFiles<CR>
nnoremap <silent> <leader>fp :FzfHistory<CR>
nnoremap <silent> <leader>fb  :FzfBuffers<CR>
nnoremap <silent> <leader>fgl :FzfBLines<CR>
nnoremap <silent> <leader>f`  :FzfMarks<CR>
nnoremap <silent> <leader>f; :FzfCommands<CR>
# NOTE: BTags generates tags for the current buffer on a fly despite having project-wide "tags"
nnoremap <silent> <leader>f] :FzfBTags<CR>
nnoremap <silent> <leader>f} :FzfTags<CR>
nnoremap <silent> <F1> :FzfHelptags<CR>
inoremap <silent> <F1> <Esc>:FzfHelptags<CR>
cnoremap <silent> <expr> <C-'> getcmdtype() == ":" ? "<C-u>:FzfHistory:<CR>" : "<Esc>:FzfHistory/<CR>"
cnoremap <silent> <C-;> <C-u>:FzfCommands<CR>

# Override 'FzfCommands' command to fuzzy search only by 2nd column (command name)
# <Enter> to pick command but not execute, <C-x> to execute immediately
command! -nargs=0 FzfCommands call fzf#vim#commands({ 'options': ['--nth', '2'] })

# Hide statusline in fzf window
augroup ftdetect_fzf
  autocmd! FileType fzf
  autocmd FileType fzf {
      set laststatus=0 noshowmode noruler
      autocmd BufLeave <buffer> set laststatus=2 showmode ruler
    }
augroup END
