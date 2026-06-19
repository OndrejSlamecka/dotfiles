syntax on
set termguicolors
filetype plugin indent on
colorscheme catppuccin-mocha

set number " Show line numbers
set showcmd " Show incomplete commands
set scrolloff=6 " Pad scrolling
set inccommand=split " Preview substitutions

" Map <Leader> to ',' and use ';' instead of ':', ';;' instead of ';'
let mapleader=","
map ; :
noremap ;; ;

" jj to Esc
imap jj <Esc>

" Wildmenu
set wildmenu
set wildchar=<S-Tab>
set wildignore+=*\\tmp\\*,*.swp,*.swo,*.zip,.git,.cabal-sandbox
set wildmode=list:longest,full

" Backspace behaviour
set backspace=eol,start,indent
set whichwrap+=<,>,h,l

" Default indentation
set expandtab
set tabstop=4
set shiftwidth=4

" Set textwidth and wrap
set tw=160
set wrap

"" COMMANDS
map <C-n> :NERDTreeToggle<CR>

" fzf is the best CtrlP
nmap <C-P> :FZF<CR>
nnoremap <silent> <Leader>rg :Rg <C-R><C-W><CR>

" Add emacs-like bindings for the command line
:cnoremap <C-a> <Home>
:cnoremap <C-b> <Left>
:cnoremap <C-f> <Right>
:cnoremap <C-d> <Delete>
:cnoremap <M-b> <S-Left>
:cnoremap <M-f> <S-Right>
:cnoremap <M-d> <S-Right><Delete>
:cnoremap <Esc>b <S-Left>
:cnoremap <Esc>f <S-Right>
:cnoremap <Esc>d <S-Right><Delete>
:cnoremap <C-g> <C-c>

" System clipboard copy
vmap <C-c> "+y

" Go to tag in a new tab
nnoremap <silent><Leader><C-]> <C-w><C-]><C-w>T

" Medium speed scrolling with shift and arrows
nmap <S-Up> 5k
nmap <S-Down> 5j
vmap <S-Up> 5k
vmap <S-Down> 5j
imap <S-Up> <Esc>5ki
imap <S-Down> <Esc>5ji

" <Leader><Space> redraws the screen and removes any search highlighting
nnoremap <Leader><Space> :nohl<CR><C-l>

" Switching tabs
nmap <C-Left> :tabp<CR>
nmap <C-Right> :tabn<CR>

" Split navigation
nnoremap <C-j> <C-w><C-j>
nnoremap <C-k> <C-w><C-k>
nnoremap <C-l> <C-w><C-l>
nnoremap <C-h> <C-w><C-h>

" Switching sides in diff mode
if &diff " in diff mode
    nmap <C-h> <C-w><C-w>
    nmap <C-l> <C-w><C-w>
endif

" Write with `sudo` by issuing the :w!! command
cmap w!! w !sudo tee > /dev/null %

" q also closes quickfix window
" http://stackoverflow.com/a/7477056
aug QFClose
  au!
  au WinEnter * if winnr('$') == 1 && (getbufvar(winbufnr(winnr()), "&buftype") == "quickfix")|q|endif
aug END

" Remove trailing whitespace on save --
" http://stackoverflow.com/a/1618401/2043510
fun! <SID>StripTrailingWhitespaces()
    let l = line(".")
    let c = col(".")
    %s/\s\+$//e
    call cursor(l, c)
endfun

autocmd BufWritePre * :call <SID>StripTrailingWhitespaces()

" Identify the syntax highlighting group used at the cursor using F10
" http://vim.wikia.com/wiki/Identify_the_syntax_highlighting_group_used_at_the_cursor
map <F10> :echo "hi<" . synIDattr(synID(line("."),col("."),1),"name") . '> trans<'
\ . synIDattr(synID(line("."),col("."),0),"name") . "> lo<"
\ . synIDattr(synIDtrans(synID(line("."),col("."),1)),"name") . ">"<CR>
