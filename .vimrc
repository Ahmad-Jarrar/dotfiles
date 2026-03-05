syntax on
filetype plugin indent on

" --- Appearance ---
set number
set relativenumber
set termguicolors
set cursorline
set showmatch
set colorcolumn=80
set signcolumn=yes
set laststatus=2

" Status line (no plugins needed)
set statusline=
set statusline+=\ %f        " file path
set statusline+=\ %m%r      " modified/readonly flags
set statusline+=%=           " right align
set statusline+=\ %y         " file type
set statusline+=\ %l:%c      " line:column
set statusline+=\ %p%%       " percentage

" --- Indentation ---
set tabstop=4
set shiftwidth=4
set expandtab
set autoindent
set smartindent

" --- Search ---
set hlsearch
set incsearch
set ignorecase
set smartcase

" --- Quality of life ---
set scrolloff=8
set sidescrolloff=8
set wildmenu
set wildmode=longest:full,full
set backspace=indent,eol,start
set clipboard=unnamed
set mouse=a
set hidden
set noswapfile
set nobackup
set undofile
set undodir=~/.vim/undodir

" --- Splits ---
set splitright
set splitbelow

" --- Key mappings ---
" Clear search highlight with Escape
nnoremap <Esc> :nohlsearch<CR>

" Move between splits easily
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Move lines up/down in visual mode
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Keep cursor centered when scrolling
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

" Keep search results centered
nnoremap n nzzzv
nnoremap N Nzzzv
