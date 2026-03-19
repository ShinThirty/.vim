# Vim Key Bindings Cheatsheet

Leader: `<Space>`

## Find (fzf)

| Key         | Action              |
|-------------|---------------------|
| \<leader\>ff | Files              |
| \<leader\>fr | Recent files       |
| \<leader\>fb | Buffers            |
| \<leader\>fgl | Buffer lines      |
| \<leader\>f` | Marks              |
| \<leader\>f; | Commands           |
| \<leader\>f] | Buffer tags        |
| \<leader\>f} | Project tags       |
| F1          | Help tags           |

## Git (hunk, signify)

| Key         | Action              |
|-------------|---------------------|
| \<leader\>gp | Preview hunk       |
| \<leader\>gu | Undo hunk          |
| ih / ah     | Hunk text object    |

## Git (fugitive + fzf)

| Key         | Action              |
|-------------|---------------------|
| \<leader\>Gs | Git status         |
| \<leader\>GS | Git files (modified)|
| \<leader\>Glo | Git log           |
| \<leader\>GlL | Git log (all)     |
| \<leader\>Glb | Buffer commits    |
| \<leader\>Gh | File history (Gclog)|
| \<leader\>Ge | Return to working tree |
| \<leader\>Gb | Git blame          |
| \<leader\>Gdw | Diff working tree |
| \<leader\>Gd~ | Diff ancestor     |
| \<leader\>Gu | Revert file (Gread)|

## Search

| Key         | Action              |
|-------------|---------------------|
| g/          | Instant ripgrep     |
| g?          | Print match count   |
| \<leader\>/ | Search with motion  |
| \<leader\>/w | Search word        |
| \<leader\>/W | Search WORD        |
| \<leader\>// | Repeat search project-wide |
| \<leader\>? | Jump to last search position |
| C-s         | Substitute (:%s/)   |

## Toggle

| Key         | Action              |
|-------------|---------------------|
| \<leader\>th | Search highlighting|
| \<leader\>tn | Relative line numbers |
| \<leader\>tw | Line wrap          |
| \<leader\>tz | Folding            |

## Folding

| Key         | Action              |
|-------------|---------------------|
| \<leader\>z | Focus fold (close others) |
| zJ / zK     | Next / prev opened fold |
| zj / zk     | Next / prev fold    |
| [z / ]z     | Start / end of fold |

## Line Manipulation

| Key         | Action              |
|-------------|---------------------|
| M           | Split line at cursor|
| A-Down / A-Up | Move line down / up |

## Window

| Key         | Action              |
|-------------|---------------------|
| C-h/j/k/l  | Navigate windows    |
| \           | Window prefix (C-w) |
| C-w \\      | Maximize split     |
| C-w > / <   | Resize width        |
| C-w + / -   | Resize height       |
| C-w q       | Smart quit window   |
| \<leader\>Q | Quit all            |
| q           | Quit (readonly) / record macro |

## Editing

| Key         | Action              |
|-------------|---------------------|
| Y           | Yank to end of line |
| gA          | EasyAlign (motion)  |
| gA (visual) | EasyAlign (selection)|
| . (visual)  | Repeat on each line |

## Insert Mode

| Key         | Action              |
|-------------|---------------------|
| C-v p / P   | Paste from clipboard |
| C-v c       | Insert char by code |
| C-v d       | Insert digraph      |
| C-r         | Paste (undoable)    |
| C-x C-k     | fzf word completion |
| C-x C-f     | fzf path completion |
| C-x C-l     | fzf line completion |

## Command Mode

| Key         | Action              |
|-------------|---------------------|
| %%          | Current file path   |
| ##          | Alternate file path |
| C-'         | fzf command history |
| C-;         | fzf commands        |

## View / UI

| Key         | Action              |
|-------------|---------------------|
| \<leader\>x | Toggle terminal     |
| \<leader\>[ | Toggle undotree     |
| \<leader\>\<leader\>v | Reload vimrc |
