set nocompatible
set encoding=utf-8
set number
set relativenumber
syntax on
filetype plugin indent on

set noexpandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set smartindent
set cino={0
set autoindent

set cursorline
set showmatch
set smartcase
set ignorecase
set hlsearch
set incsearch
set nowrap

imap jk <Esc>
nnoremap <Esc>j :m .+1<CR>==
nnoremap <Esc>k :m .-2<CR>==
xnoremap <Esc>j :m '>+1<CR>gv=gv
xnoremap <Esc>k :m '<-2<CR>gv=gv

autocmd FileType c nnoremap <F5> :w<CR>:!gcc % -o %< && ./%<<CR>

autocmd FileType c setlocal commentstring=//\ %s
autocmd FileType c setlocal formatoptions=croql
autocmd FileType c setlocal makeprg=gcc\ -Wall\ -Wextra\ -std=c11\ %

let g:user42 = 'tozaki'
let g:mail42 = 'tozaki@student.42.jp'

call plug#begin()
Plug 'lambdalisue/vim-fern'
call plug#end()
nnoremap <C-n> :Fern . -reveal=% -drawer -toggle -width=25<CR>
let g:fern_disable_startup_warnings = 1
