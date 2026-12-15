" Editing
nnoremap <C-s> :w<CR>
nnoremap <leader>s :update<CR>
nnoremap <C-z> u
inoremap <C-z> <C-o>u
nnoremap <C-a> ggVG
xnoremap <C-a> <Esc>ggVG
nnoremap zz za

" Clipboard
function! s:CopyToClipboard() abort
  if executable('pbcopy')
    call system('pbcopy', getreg('"'))
  elseif has('clipboard')
    call setreg('+', getreg('"'), getregtype('"'))
  endif
endfunction

xnoremap <silent> <C-c> y:call <SID>CopyToClipboard()<CR>
xnoremap <silent> <C-x> d:call <SID>CopyToClipboard()<CR>

if executable('pbpaste')
  nnoremap <silent> <C-v> "=system('pbpaste')<CR>p
  inoremap <silent> <C-v> <C-r><C-o>=system('pbpaste')<CR>
elseif has('clipboard')
  nnoremap <C-v> "+p
  inoremap <C-v> <C-r><C-o>+
else
  nnoremap <C-v> p
  inoremap <C-v> <C-r><C-o>"
endif

" Panes and open files
" Ctrl+Q or \q quits Vim and warns about unsaved edits.
nnoremap <C-q> :qa<CR>
nnoremap <leader>q :qa<CR>
nnoremap <leader>x :q<CR>
nnoremap <Tab> :bnext<CR>
nnoremap <S-Tab> :bprevious<CR>

if exists('g:plugs')
  nnoremap <leader>e :NERDTreeToggle<CR>
  nnoremap <leader>d :Bdelete<CR>
  nnoremap ZZ :update<CR>:Bdelete<CR>
  nmap <C-l> <Plug>NERDCommenterToggle
  xmap <C-l> <Plug>NERDCommenterToggle
endif

" Find plain text in PHP files under the current Git project.
function! s:SearchPhpText() abort
  let query = input('Find PHP text: ')
  if empty(query)
    return
  endif

  let root = trim(system('git rev-parse --show-toplevel'))
  if v:shell_error
    echo 'Open a Git project with :cd /path/to/project, then search again.'
    return
  endif

  let args = ['git', '-C', root, 'grep', '--no-color', '-n', '-I', '-F',
        \ '--untracked', '--exclude-standard', '-e', query, '--', '*.php',
        \ ':(exclude)vendor/**', ':(exclude)node_modules/**',
        \ ':(exclude)tmp/**', ':(exclude)storage/**']
  let lines = systemlist(join(map(args, 'shellescape(v:val)'), ' '))
  let status = v:shell_error
  if status > 1
    echoerr join(lines, ' ')
    return
  endif

  let matches = []
  for line in lines
    let parts = matchlist(line, '^\(.\{-}\.php\):\(\d\+\):\(.*\)$')
    if !empty(parts)
      call add(matches, {'filename': root . '/' . parts[1],
            \ 'lnum': str2nr(parts[2]), 'text': parts[3]})
    endif
  endfor

  call setqflist([], ' ', {'title': 'PHP search: ' . query, 'items': matches})
  if empty(matches)
    cclose
    echo 'No PHP matches for ' . query
  else
    copen
  endif
endfunction

nnoremap <C-f> :call <SID>SearchPhpText()<CR>
nnoremap <leader>f :call <SID>SearchPhpText()<CR>

" PHP navigation with Intelephense
augroup php_navigation
  autocmd!
  if exists('g:plugs')
    autocmd FileType php nmap <buffer> <C-d> <Plug>(lsp-definition)
    autocmd FileType php nmap <buffer> <C-k> <Plug>(lsp-hover)
  endif
augroup END
