" PHP Vim
set nocompatible
let mapleader = '\'

let s:config_dir = fnamemodify(resolve(expand('<sfile>:p')), ':h')
let s:data_root = empty($XDG_DATA_HOME) ? expand('~/.local/share') : $XDG_DATA_HOME
let s:data_dir = s:data_root . '/php-vim'
let s:plug_file = s:data_dir . '/autoload/plug.vim'

if filereadable(s:plug_file)
  execute 'source ' . fnameescape(s:plug_file)
  call plug#begin(s:data_dir . '/plugged')

  Plug 'preservim/nerdtree'
  Plug 'preservim/nerdcommenter'
  Plug 'ctrlpvim/ctrlp.vim'
  Plug 'vim-airline/vim-airline'
  Plug 'airblade/vim-gitgutter'
  Plug 'Raimondi/delimitMate'
  Plug 'moll/vim-bbye'
  Plug 'prabirshrestha/vim-lsp'
  Plug 'mattn/vim-lsp-settings'

  call plug#end()
endif

filetype plugin indent on
syntax enable
set number
set hidden
set mouse=a
set ignorecase smartcase incsearch hlsearch

let g:airline#extensions#tabline#enabled = 1

execute 'source ' . fnameescape(s:config_dir . '/keymap.vim')
