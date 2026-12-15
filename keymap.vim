" == Key mappings ==

" Shift+Q acts as Escape in Normal, Insert, and Visual mode.
nnoremap Q <Esc>
inoremap Q <Esc>
xnoremap Q <Esc>

" == Save, undo, and close ==

" Ctrl+S writes the current file. \s writes it if it changed.
nnoremap <C-s> :w<CR>
nmap <Leader>s :update<CR>

" Ctrl+Q quits Vim and warns about unsaved edits.
nnoremap <C-q> :qa<CR>

" Ctrl+Z undoes the last edit in Normal and Insert mode.
nnoremap <C-z> u
inoremap <C-z> <C-o>u

" ZZ saves changes and closes the current buffer.
nmap ZZ :update<CR>:Bd<CR>

" \x closes the current pane.
nmap <leader>x :q<CR>

" == Select, copy, cut, and paste ==

" Ctrl+A selects the whole file in the active pane.
nnoremap <C-a> ggVG
xnoremap <C-a> <Esc>ggVG

" Ctrl+C copies the selection to Vim and the Mac clipboard.
xnoremap <silent> <C-c> y:call system('/usr/bin/pbcopy', getreg('"'))<CR>

" Ctrl+X cuts the selection and copies it to the Mac clipboard.
xnoremap <silent> <C-x> d:call system('/usr/bin/pbcopy', getreg('"'))<CR>

" Ctrl+V pastes from the Mac clipboard in Normal and Insert mode.
nnoremap <silent> <C-v> "=system('/usr/bin/pbpaste')<CR>p
inoremap <silent> <C-v> <C-r><C-o>=system('/usr/bin/pbpaste')<CR>

" == PHP navigation with Intelephense ==

augroup php_navigation
  autocmd!

  " Ctrl+D jumps to the definition under the cursor.
  autocmd FileType php nmap <buffer> <C-d> <Plug>(lsp-definition)

  " Ctrl+K shows the signature and any available documentation.
  autocmd FileType php nmap <buffer> <C-k> <Plug>(lsp-hover)
augroup END

" == Other project shortcuts ==

" zz opens or closes the fold under the cursor.
nnoremap zz za

" \m removes main, saves open files, and builds using the Makefile.
nmap <Leader>m :!rm -rf main<CR>:wa<CR>:make<CR>:cw<CR>

" \o opens the current file and line on GitHub in your browser.
nnoremap <leader>o :!echo `git url`/blob/`git rev-parse --abbrev-ref HEAD`/%\#L<C-R>=line('.')<CR> \| xargs open<CR><CR>

" \f searches for text across PHP files in app/.
function! SearchPhpText() abort
  let text = input('Find PHP text: ')
  if empty(text)
    return
  endif
  execute 'vimgrep /\V' . escape(text, '\/') . '/j app/**/*.php'
  copen
endfunction

nnoremap <leader>f :call SearchPhpText()<CR>

" Ctrl+F searches text across PHP files in app/.
nnoremap <C-f> :call SearchPhpText()<CR>

" == ssarcandy-vim README shortcuts ==
"
" | Keys | Mode | Function | Note |
" |------|------|----------|------|
" | \s | Normal | Save current file | Writes if changed |
" | Tab | Normal | Next open file | |
" | Backtick | Normal | Previous open file | |
" | \d | Normal | Close current file | Warns about unsaved edits |
" | \x | Normal | Close current pane | |
" | Ctrl+L | Normal/Insert | Toggle comments | |
" | Ctrl+M | Normal | Show or hide NERDTree | |
" | Ctrl+W, then w | Normal | Switch to next pane | |
" | \m | Normal | Build project | Requires Makefile, removes main first |
" | :!./a.out | Command line | Run a.out | Uses current directory |
" | Ctrl+T | Normal | Open Taglist | C/C++ |
" | Ctrl+P | Normal | Find a file by name | Opens CtrlP |
" | = | Normal | Align = and : | JavaScript |
" | q | Error list | Close the JSHint error list | JavaScript |
" | F9 | Normal/Insert | Next JSHint error | JavaScript |
" | F7 | Normal/Insert | Previous JSHint error | JavaScript |
