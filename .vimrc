" An example for a vimrc file.
"
" Maintainer:	The Vim Project <https://github.com/vim/vim>
" Last Change:	2023 Aug 10
" Former Maintainer:	Bram Moolenaar <Bram@vim.org>
"
" To use it, copy it to
"	       for Unix:  ~/.vimrc
"	      for Amiga:  s:.vimrc
"	 for MS-Windows:  $VIM\_vimrc
"	      for Haiku:  ~/config/settings/vim/vimrc
"	    for OpenVMS:  sys$login:.vimrc

" When started as "evim", evim.vim will already have done these settings, bail
" out.
if v:progname =~? "evim"
  finish
endif

" Get the defaults that most users want.
source $VIMRUNTIME/defaults.vim

set backup		" keep a backup file (restore to previous version)
if has('persistent_undo')
  set undofile	" keep an undo file (undo changes after closing)
endif

set backupdir=~/.vim/.backup/
set directory=~/.vim/.swp/
set undodir=~/.vim/.undo/

if &t_Co > 2 || has("gui_running")
  " Switch on highlighting the last used search pattern.
  set hlsearch
endif

" Put these in an autocmd group, so that we can delete them easily.
augroup vimrcEx
  au!

  " For all text files set 'textwidth' to 78 characters.
  autocmd FileType text setlocal textwidth=78
augroup END

" Add optional packages.
"
" The matchit plugin makes the % command work better, but it is not backwards
" compatible.
" The ! means the package won't be loaded right away but when plugins are
" loaded during initialization.
if has('syntax') && has('eval')
  packadd! matchit
endif

" setting nocompatible isn't necessary in vim I believe,
" because if it detects a vimrc it will automatically enable nocompatible
" putting it here just in case that isn't correct
set nocompatible

" turn on line numbers and relative line numbers by default
" This means that the current line will be shown as the actual line in the
" file and around that line we will see relative numbers
set number
set relativenumber

" map setting relative line nums to a key combo
nnoremap <leader>r :set relativenumber!<CR>

" map setting line numbers to a key combo
nnoremap <leader>n :set number!<CR>

" by default vim will set the text width to 78 - 80 chars
" *I think* not sure, I thought it was 80 but my vim has textwidth set to 78 
" Anyway, I read that google c++ guidelines specify 100 and other style guidelines will specify even
" more. The 80 char limit was due to ancient terminals or other interface devices. My 32 inch
" monitor shouldn't be limited to 100 chars.
set textwidth=100

" highlight searches and incomplete search results
set hls
set is





" ------------------------------------------------------------
" ------------------------ EMOJIS!!! ------------------------- 
" ------------------------------------------------------------
" Map \emos to 😄 (smile)
nnoremap \emos i😄<Esc>

" Map \emot to 👍 (thumbs up)
nnoremap \emot i👍<Esc>

" Map \emoc to ✅ (check)
nnoremap \emoc i✅<Esc>

" Map \emox to ❌ (x)
nnoremap \emox i❌<Esc>

" ------------------------------------------------------------
" ------------------------- END EMOJIS! ---------------------- 
" ------------------------------------------------------------
