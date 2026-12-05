" filename: .vimrc
" Ulvican Kahya aka ulville 2024
" Last edited: 26.11.2026
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"""""""""""< Ulvican Kahya .vimrc VIM Configuration File >""""""""""""
"""""""""""*=============================================*""""""""""""


""< Built-in Plugins >""""""""""""""""""""""""""""""""""""""""""""""""
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

packadd comment
packadd hlyank


""< Vim.Plug Plugin Manager >"""""""""""""""""""""""""""""""""""""""""
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

call plug#begin()

Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'preservim/nerdtree'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'vimwiki/vimwiki'

" # Colorscheme plugins
Plug 'NLKNguyen/papercolor-theme'
Plug 'ThunderBoltCODMYT/gruber-darker.vim'
Plug 'ayu-theme/ayu-vim'
Plug 'catppuccin/vim', { 'as': 'catppuccin', 'branch': 'main' }
Plug 'dracula/vim',    { 'as': 'dracula' }
Plug 'https://codeberg.org/lifepillar/vim-solarized8'
Plug 'joshdick/onedark.vim', { 'as': 'onedark' }
Plug 'morhetz/gruvbox'
Plug 'oxidescheme/vim'
Plug 'rose-pine/vim',  { 'as': 'rose-pine' }
Plug 'tomasiser/vim-code-dark',   { 'as': 'code-dark' }
Plug 'tssm/c64-vim-color-scheme', { 'as': 'c46' }

call plug#end()


""< General Options >"""""""""""""""""""""""""""""""""""""""""""""""""
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

filetype plugin indent on
set autoindent
set backspace=indent,eol,start
set hlsearch
set incsearch
set linebreak
set listchars=tab:↦\ ,trail:›,extends:⟩,precedes:⟨,nbsp:␣,space:·
set nocompatible
set number
set relativenumber
set scrolloff=5
set tabstop=4 softtabstop=0 expandtab shiftwidth=4 smarttab
set termguicolors
set wildmenu
set wildoptions=pum
set wildmode=full
set cursorline
syntax on

" if linux console don't use weird unicode chars
if $TERM == "linux"
    set listchars=tab:>\ ,trail:@,extends:},precedes:{,nbsp:_,space:·
    set notermguicolors
    set nocursorline
endif

" GVim Specific
set guifont=IosevkaTerm_NFM:h11


""< Key Maps >""""""""""""""""""""""""""""""""""""""""""""""""""""""""
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

let mapleader = " "

inoremap jj <Esc>

nnoremap <leader><space> :nohlsearch<CR>
nnoremap <leader>ws :set list!<CR>

nnoremap <leader>cd :cd %:p:h<CR>

nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k
nnoremap <leader>l <C-w>l


""< Color Cycler Function And Keymaps >"""""""""""""""""""""""""""""""
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

let g:colors = getcompletion('', 'color')

func! PrintColor(timer)
    echo g:colors_name
endfunc

func! NextColors()
    let idx = index(g:colors, g:colors_name)
    let collen = len(g:colors)
    let color = (idx + 1 >= collen ? g:colors[0] : g:colors[idx + 1])
    exe "colo " .. color
    let timer_id = timer_start(50, 'PrintColor')
endfunc

func! PrevColors()
    let idx = index(g:colors, g:colors_name)
    let color = (idx - 1 < 0 ? g:colors[-1] : g:colors[idx - 1])
    exe "colo " .. color
    let timer_id = timer_start(50, 'PrintColor')
endfunc

nnoremap <leader>cc :call NextColors()<CR>
nnoremap <leader>cx :call PrevColors()<CR>


""< Toggle colorcolumn >""""""""""""""""""""""""""""""""""""""""""""""
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

func! ToggleColorColumn()
    if &colorcolumn == ''
        set colorcolumn=81
    else
        set colorcolumn=
    endif
endfunc

nnoremap <c-<> :call ToggleColorColumn()<CR>
nnoremap <c-<><c-<> :set colorcolumn=


"""< Toggle background >"""""""""""""""""""""""""""""""""""""""""""""
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

func! PrintBackground(timer)
    echo "background=" .. &background
endfunc

func! ToggleBackground()
    if &background == 'light'
        set background=dark
        let timer_id = timer_start(50, 'PrintBackground')
    else
        set background=light
        let timer_id = timer_start(50, 'PrintBackground')
    endif
endfunc

nnoremap <leader>d :call ToggleBackground()<CR>


""< Settings for Plugins >""""""""""""""""""""""""""""""""""""""""""""
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" Airline Plugin Settings
"""""""""""""""""""""""""""""""""""
let g:airline_powerline_fonts = 1
set noshowmode " dont show mode since we have airline


" CodeDark Theme Settings
"""""""""""""""""""""""""""""""""""
let g:codedark_modern=1
let g:codedark_italics=1
let g:codedark_transparent=1


" NERDTree Settings
"""""""""""""""""""""""""""""""""""
nnoremap <leader>e :NERDTreeToggle<CR>


" VimWiki Settings
"""""""""""""""""""""""""""""""""""
let g:vimwiki_list = [
            \    {
            \        'path'    : $NOTE_DIR,
            \        'syntax'  : 'markdown',
            \        'ext'     : 'md',
            \        'listsyms': ' .oOx'
            \    }
            \]
let g:vimwiki_global_ext = 0


" FZF Settings
"""""""""""""""""""""""""""""""""""
let g:fzf_vim = {} " initialize fzf.vim
" let g:fzf_vim.preview_window = ['right,50%', 'ctrl-.']
let g:fzf_layout = {
            \    'window': {
            \        'width': 0.9,
            \        'height': 0.6,
            \        'border': 'rounded'
            \    }
            \}

" FZF Key Maps
"""""""""""""""""""""""""""""""""""
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :RG<CR>
nnoremap <leader>fc :Colors<CR>


" # Set Color Scheme
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
colorscheme gruber-darker
if $TERM == "linux"
    colorscheme default
endif


" EOF
