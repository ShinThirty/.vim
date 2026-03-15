vim9script

# Get visually selected text based on given visualMode
export def GetSelectedText(visualmode: string): string
  var saved_unnamed_register = @@
  if visualmode ==# 'v' || visualmode ==# 'V'
    normal! `<v`>y
  elseif visualmode ==# 'char'
    normal! `[v`]y
  else
    return ''
  endif
  var selection = @@
  @@ = saved_unnamed_register

  return selection
enddef
