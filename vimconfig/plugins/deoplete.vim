" Keep the completion shortcut even when Python completion is unavailable.
inoremap <expr><tab> pumvisible() ? "\<c-n>" : "\<tab>"

" Deoplete's Vim RPC bridge needs embedded Python 3 support.
if (!has('nvim') && !has('python3'))
      \ || !isdirectory(g:php_vim_data_dir . '/plugged/deoplete.nvim')
  finish
endif

" -------------- deoplete ---------------
"Note: This option must set it in .vimrc(_vimrc).  NOT IN .gvimrc(_gvimrc)!

let g:deoplete#enable_at_startup = 1
call deoplete#custom#option('yarp', v:true)
call deoplete#custom#var('file', {'enable_buffer_path': v:true})

" deoplete tab-complete


autocmd InsertEnter * call deoplete#enable()


"call deoplete#enable()

