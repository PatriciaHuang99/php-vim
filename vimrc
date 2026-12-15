" Personal Vim configuration, migrated from the customized SSARCandy setup.
set nocompatible
let mapleader = '\'

let s:config_dir = fnamemodify(resolve(expand('<sfile>:p')), ':h')
let s:data_root = empty($XDG_DATA_HOME) ? expand('~/.local/share') : $XDG_DATA_HOME
let g:php_vim_data_dir = s:data_root . '/php-vim'
let s:plug_file = g:php_vim_data_dir . '/autoload/plug.vim'

if filereadable(s:plug_file)
  execute 'source ' . fnameescape(s:plug_file)
  call plug#begin(g:php_vim_data_dir . '/plugged')

  Plug 'mileszs/ack.vim'
  Plug 'moll/vim-bbye'
  Plug 'ctrlpvim/ctrlp.vim'
  Plug 'Raimondi/delimitMate'
  Plug 'othree/es.next.syntax.vim', {'for': ['js', 'javascript']}
  Plug 'haya14busa/incsearch.vim'
  Plug 'Yggdroot/indentLine'
  Plug 'scrooloose/nerdcommenter'
  Plug 'scrooloose/nerdtree'
  Plug 'scrooloose/syntastic'
  Plug 'godlygeek/tabular'
  Plug 'vim-scripts/taglist.vim', {'for': ['cpp', 'hpp', 'h', 'c']}
  Plug 'vim-airline/vim-airline'
  Plug 'vim-airline/vim-airline-themes'
  Plug 'Chiel92/vim-autoformat'
  Plug 'skammer/vim-css-color', {'for': ['css', 'less', 'sass']}
  Plug 'airblade/vim-gitgutter'
  Plug 'fatih/vim-go', {'for': ['go']}
  Plug 'pangloss/vim-javascript', {'for': ['js', 'javascript']}
  Plug 'terryma/vim-multiple-cursors'
  Plug 'myhere/vim-nodejs-complete', {'for': ['js', 'javascript']}
  Plug 'tpope/vim-sleuth'
  Plug 'honza/vim-snippets'
  Plug 'othree/yajs.vim'
  Plug 'ivalkeen/nerdtree-execute'
  Plug 'davidhalter/jedi-vim', {'for': ['py']}
  Plug 'andviro/flake8-vim', {'for': ['py']}
  Plug 'vim-tw/vimcdoc-tw'

  " deoplete related plugins
  Plug 'Shougo/deoplete.nvim'
  Plug 'roxma/nvim-yarp'
  Plug 'roxma/vim-hug-neovim-rpc'

  " == PHP navigation with Intelephense
  Plug 'prabirshrestha/vim-lsp'
  Plug 'mattn/vim-lsp-settings'

  let g:lsp_diagnostics_enabled = 0

  call plug#end()
endif

" Load the copied theme and JavaScript helpers from this repository.
execute 'set runtimepath^=' . fnameescape(s:config_dir)
execute 'set runtimepath+=' . fnameescape(s:config_dir . '/after')

execute 'source ' . fnameescape(s:config_dir . '/vimconfig/general.vim')
execute 'source ' . fnameescape(s:config_dir . '/keymap.vim')

for s:plugin_config in ['airline', 'ctrlp', 'flake8', 'gitgutter', 'incsearch',
      \ 'indentLine', 'deoplete', 'nerdcommenter', 'nerdtree', 'syntastic', 'vim-go']
  execute 'source ' . fnameescape(s:config_dir . '/vimconfig/plugins/' . s:plugin_config . '.vim')
endfor
