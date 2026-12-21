" From the repository root:
"   vim -Nu NONE -i NONE -n -es -S test/colors.vim
"   nvim --headless -u NONE -i NONE -n -S test/colors.vim
execute 'set runtimepath^=' . fnameescape(expand('<sfile>:p:h:h'))
if !has('nvim')
  set t_Co=256
endif

function! s:CheckTheme() abort
  call assert_equal('windflower', g:colors_name)
  call assert_equal('dark', &background)
  call assert_equal('254', synIDattr(hlID('Normal'), 'fg', 'cterm'))
  call assert_equal('234', synIDattr(hlID('Normal'), 'bg', 'cterm'))
  call assert_equal('107', synIDattr(hlID('String'), 'fg', 'cterm'))
  call assert_equal('1', synIDattr(hlID('DiffDelete'), 'underline', 'cterm'))
  if has('nvim-0.7')
    call assert_equal(hlID('VertSplit'), synIDtrans(hlID('WinSeparator')))
  endif
  if has('termguicolors') || has('gui_running')
    call assert_equal('#e4e4e4', synIDattr(hlID('Normal'), 'fg', 'gui'))
    call assert_equal('#1c1c1c', synIDattr(hlID('Normal'), 'bg', 'gui'))
    call assert_equal('#87af5f', synIDattr(hlID('String'), 'fg', 'gui'))
    call assert_equal('1', synIDattr(hlID('DiffDelete'), 'underline', 'gui'))
  endif
endfunction

" Switching color modes must not require reapplying the theme.
if has('termguicolors')
  set notermguicolors
endif
colorscheme windflower
call assert_false(exists('g:syntax_on'))
call s:CheckTheme()
if has('termguicolors')
  call assert_false(&termguicolors)
  set termguicolors
  call s:CheckTheme()
endif

syntax enable
colorscheme default
colorscheme windflower
call assert_true(exists('g:syntax_on'))
call s:CheckTheme()

if !empty(v:errors)
  call writefile(v:errors, '/dev/stderr')
  cquit
endif
qa!
