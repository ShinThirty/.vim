" Get visually selected text based on given visualMode
function! _#util#get_selected_text(visualmode) abort
  let saved_unnamed_register = @@
  if a:visualmode ==# 'v' || a:visualmode ==# 'V'
    normal! `<v`>y
  elseif a:visualmode ==# 'char'
    normal! `[v`]y
  else
    return
  endif
  let selection = @@
  let @@ = saved_unnamed_register

  return selection
endfunction

" Constructs the necessary inputs for vim-plug for conditionally loaded plugin
function! _#util#loadWhen(cond, ...)
  let opts = get(a:000, 0, {})
  return a:cond ? opts : extend(opts, { 'on': [], 'for': [] })
endfunction
