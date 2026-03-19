vim9script

if exists('g:__loaded_git')
  finish
endif
g:__loaded_git = 1

import '../lib/fugitive.vim'

# Customize the options used by 'git log':
g:fzf_commits_log_options = '--graph --color=always --format="%C(yellow)%h%C(reset) %C(cyan)%d%C(reset) %s %C(240)%cr%C(reset)"'
g:__fzf_commits_log_options = g:fzf_commits_log_options

# Open diffs in a new tab
# NOTE: this overwrites old deprecated :Gdiff command from vim-fugitive
command! -nargs=* Gdiff tabedit % | Gvdiffsplit <args>
command! -nargs=* GdiffUpstream tabedit % | exe "Gdiffsplit " .. trim(system("git merge-base HEAD $REVIEW_UPSTREAM"))

# Git (fugitive + fzf) — <leader>G prefix
nnoremap <silent> <leader>Gs :Git<CR>
nnoremap <silent> <leader>GS :FzfGFiles?<CR>

# Git log
nnoremap <silent> <leader>Glo :FzfCommits<CR>
nnoremap <silent> <leader>GlL <ScriptCmd>FzfAllCommits()<CR>
nnoremap <silent> <leader>Glb :FzfBCommits<CR>

# Load file snapshots from previous revisions into a loclist
nnoremap <silent> <leader>Gh :0Gclog<CR>
vnoremap <silent> <leader>Gh :Gclog<CR>

# Return to working tree version from blob/blame/log
nnoremap <silent> <leader>Ge :Gedit<CR>

# Git blame
nnoremap <silent> <leader>Gb :Git blame<CR>

# Diff (vs working tree, vs ancestor commit)
# NOTE: use :Gedit | GdiffTab HEAD, to compare index vs HEAD
nnoremap <silent> <leader>Gdw :Gdiff<CR>
nnoremap <silent> <leader>Gd~ :Gdiff !~<CR>

# Undo changes in working tree (revert entire file)
nnoremap <silent> <leader>Gu :Gread<CR>

augroup aug_git_integration
  au!

  # Show Fugitive status window in separate tab
  autocmd BufEnter */.git/index {
      if !exists('b:created') && get(b:, 'fugitive_type', '') == 'index'
        b:created = 1
        wincmd T
      endif
    }

  # Collapse status window when viewing diff or editing commit message
  autocmd BufLeave */.git/index fugitive.OnStatusBufferEnterOrLeave(false)
  autocmd BufEnter */.git/index fugitive.OnStatusBufferEnterOrLeave(true)

  # Delete fugitive buffers automatically on leave
  autocmd BufReadPost fugitive://* set bufhidden=wipe
augroup END

# Show all commits (e.g git log --all) by changing log options for the duration of the command
def FzfAllCommits()
  g:fzf_commits_log_options ..= ' --all'
  execute 'FzfCommits'
  autocmd BufWinLeave * ++once g:fzf_commits_log_options = g:__fzf_commits_log_options
enddef

# PLUGIN: vim-signify
# Undo and preview diff hunks in normal mode
nnoremap <silent> <leader>gp :SignifyHunkDiff<cr>
nnoremap <silent> <leader>gu :SignifyHunkUndo<cr>

# Text objects for diff hunks
omap ih <Plug>(signify-motion-inner-pending)
xmap ih <Plug>(signify-motion-inner-visual)
omap ah <Plug>(signify-motion-outer-pending)
xmap ah <Plug>(signify-motion-outer-visual)
