" USEFUL CRAP I FORGET
"
" soft wrap line at words
" :set formatoptions=l lbr
"
" hard wrap lines 
" :set textwidth=100 wrap 
"
" Download lang lists from:
" http://ftp.vim.org/vim/runtime/spell/

filetype plugin on
filetype indent on

set number
set ruler
set hlsearch
set showmatch

" tab tinkering
set tabstop=4 softtabstop=0 expandtab shiftwidth=4 smarttab

autocmd FileType html       :setlocal tabstop=2 shiftwidth=2
autocmd FileType markdown   :setlocal tabstop=2 shiftwidth=2
autocmd FileType htmldjango :setlocal tabstop=2 shiftwidth=2

autocmd FileType sass       :setlocal tabstop=2 shiftwidth=2
autocmd FileType scss       :setlocal tabstop=2 shiftwidth=2

autocmd FileType javascript :setlocal tabstop=2 shiftwidth=2
autocmd FileType typescript :setlocal tabstop=2 shiftwidth=2
autocmd FileType svelte     :setlocal tabstop=2 shiftwidth=2

autocmd FileType json       :setlocal tabstop=2 shiftwidth=2
autocmd FileType yaml       :setlocal tabstop=2 shiftwidth=2
autocmd FileType xml        :setlocal tabstop=2 shiftwidth=2 formatoptions=l lbr

autocmd FileType terraform  :setlocal tabstop=2 shiftwidth=2 smarttab
autocmd FileType hcl        :setlocal tabstop=2 shiftwidth=2 smarttab

"                              |------------------ indent stuff --------------|       |--- text wrap ---|
autocmd FileType tex :setlocal noautoindent nocindent nosmartindent indentexpr= spell formatoptions=l lbr
autocmd FileType markdown :setlocal spell formatoptions=l lbr

" save with sudo
cmap w!! w !sudo tee > /dev/null %

" BEGIN VUNDLE STUFF
set nocompatible              " be iMproved, required
filetype off                  " required
set rtp+=~/.vim/bundle/Vundle.vim " set the runtime path to include Vundle and initialize
call vundle#begin()
" let Vundle manage Vundle, required
Plugin 'VundleVim/Vundle.vim'
Plugin 'rust-lang/rust.vim'
Plugin 'cespare/vim-toml'
Plugin 'evanleck/vim-svelte'
call vundle#end()
" END VUNDLE STUFF

" TODO show all whitespace
syntax on

" Local .vimrc stuff
set secure
set exrc

" disable the fucking scroll wheel
" TODO this still doesn't work wtf whyyy
nmap <ScrollWheelUp> <nop>
nmap <S-ScrollWheelUp> <nop>
nmap <C-ScrollWheelUp> <nop>
nmap <ScrollWheelDown> <nop>
nmap <S-ScrollWheelDown> <nop>
nmap <C-ScrollWheelDown> <nop>
nmap <ScrollWheelLeft> <nop>
nmap <S-ScrollWheelLeft> <nop>
nmap <C-ScrollWheelLeft> <nop>
nmap <ScrollWheelRight> <nop>
nmap <S-ScrollWheelRight> <nop>
nmap <C-ScrollWheelRight> <nop>

imap <ScrollWheelUp> <nop>
imap <S-ScrollWheelUp> <nop>
imap <C-ScrollWheelUp> <nop>
imap <ScrollWheelDown> <nop>
imap <S-ScrollWheelDown> <nop>
imap <C-ScrollWheelDown> <nop>
imap <ScrollWheelLeft> <nop>
imap <S-ScrollWheelLeft> <nop>
imap <C-ScrollWheelLeft> <nop>
imap <ScrollWheelRight> <nop>
imap <S-ScrollWheelRight> <nop>

vmap <S-ScrollWheelUp> <nop>
vmap <C-ScrollWheelUp> <nop>
vmap <ScrollWheelDown> <nop>
vmap <S-ScrollWheelDown> <nop>
vmap <C-ScrollWheelDown> <nop>
vmap <ScrollWheelLeft> <nop>
vmap <S-ScrollWheelLeft> <nop>
vmap <C-ScrollWheelLeft> <nop>
vmap <ScrollWheelRight> <nop>
vmap <S-ScrollWheelRight> <nop>
vmap <C-ScrollWheelRight> <nop>

smap <ScrollWheelUp> <nop>
smap <S-ScrollWheelUp> <nop>
smap <C-ScrollWheelUp> <nop>
smap <ScrollWheelDown> <nop>
smap <S-ScrollWheelDown> <nop>
smap <C-ScrollWheelDown> <nop>
smap <ScrollWheelLeft> <nop>
smap <S-ScrollWheelLeft> <nop>
smap <C-ScrollWheelLeft> <nop>
smap <ScrollWheelRight> <nop>
smap <S-ScrollWheelRight> <nop>
smap <C-ScrollWheelRight> <nop>

xmap <ScrollWheelUp> <nop>
xmap <S-ScrollWheelUp> <nop>
xmap <C-ScrollWheelUp> <nop>
xmap <ScrollWheelDown> <nop>
xmap <S-ScrollWheelDown> <nop>
xmap <C-ScrollWheelDown> <nop>
xmap <ScrollWheelLeft> <nop>
xmap <S-ScrollWheelLeft> <nop>
xmap <C-ScrollWheelLeft> <nop>
xmap <ScrollWheelRight> <nop>
xmap <S-ScrollWheelRight> <nop>
xmap <C-ScrollWheelRight> <nop>

cmap <ScrollWheelUp> <nop>
cmap <S-ScrollWheelUp> <nop>
cmap <C-ScrollWheelUp> <nop>
cmap <ScrollWheelDown> <nop>
cmap <S-ScrollWheelDown> <nop>
cmap <C-ScrollWheelDown> <nop>
cmap <ScrollWheelLeft> <nop>
cmap <S-ScrollWheelLeft> <nop>
cmap <C-ScrollWheelLeft> <nop>
cmap <ScrollWheelRight> <nop>
cmap <S-ScrollWheelRight> <nop>
cmap <C-ScrollWheelRight> <nop>

omap <ScrollWheelUp> <nop>
omap <S-ScrollWheelUp> <nop>
omap <C-ScrollWheelUp> <nop>
omap <ScrollWheelDown> <nop>
omap <S-ScrollWheelDown> <nop>
omap <C-ScrollWheelDown> <nop>
omap <ScrollWheelLeft> <nop>
omap <S-ScrollWheelLeft> <nop>
omap <C-ScrollWheelLeft> <nop>
omap <ScrollWheelRight> <nop>
omap <S-ScrollWheelRight> <nop>
omap <C-ScrollWheelRight> <nop>
