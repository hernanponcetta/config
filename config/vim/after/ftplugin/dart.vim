" Dart filetype settings (loaded after $VIMRUNTIME/ftplugin/dart.vim)

" Official Dart style uses 2-space indentation
setlocal expandtab
setlocal tabstop=2
setlocal shiftwidth=2
setlocal softtabstop=2

" C-style brace indentation tailored for Dart blocks and argument lists
setlocal cindent
setlocal cinoptions=(0,W2,j1

" Highlight the Dart style guide 80-column limit
setlocal colorcolumn=80

" Format selections or buffers with `gq` using the Dart formatter
setlocal formatprg=dart\ format

" Use `dart analyze` via `:make`
compiler dartanalyser

if exists('b:undo_ftplugin')
    let b:undo_ftplugin .= ' | '
else
    let b:undo_ftplugin = ''
endif
let b:undo_ftplugin .= 'setlocal expandtab< tabstop< shiftwidth< softtabstop< cindent< cinoptions< colorcolumn< formatprg<'
