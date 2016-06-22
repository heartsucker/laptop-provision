filetype plugin on
filetype indent on

set ruler

set hlsearch

set showmatch

" TODO show all whitespace

syntax on

" save with sudo
cmap w!! w !sudo tee > /dev/null %
