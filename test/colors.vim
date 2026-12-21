" From the repository root:
"   vim -Nu NONE -i NONE -n -es -S test/colors.vim
"   nvim --headless -u NONE -i NONE -n -S test/colors.vim
execute 'set runtimepath^=' . fnameescape(expand('<sfile>:p:h:h'))
if !has('nvim')
  set t_Co=256
endif

function! s:CheckAttr(group, attr, gui, cterm) abort
  let id = synIDtrans(hlID(a:group))
  let label = a:group . ' ' . a:attr
  call assert_equal(a:cterm, synIDattr(id, a:attr, 'cterm'), label . ' (cterm)')
  if has('termguicolors') || has('gui_running')
    call assert_equal(a:gui, synIDattr(id, a:attr, 'gui'), label . ' (gui)')
  endif
endfunction

function! s:CheckTheme() abort
  call assert_equal('windflower', g:colors_name)
  call assert_equal('dark', &background)
  call s:CheckAttr('Normal', 'fg', '#e4e4e4', '254')
  call s:CheckAttr('Normal', 'bg', '#1c1c1c', '234')
  call s:CheckAttr('String', 'fg', '#87af5f', '107')
  call s:CheckAttr('LineNr', 'fg', '#878787', '102')
  call s:CheckAttr('Special', 'fg', '#00af87', '36')
  for group in ['Statement', 'Keyword', 'StorageClass', 'Constant', 'Structure']
    call s:CheckAttr(group, 'fg', '#d78700', '172')
  endfor

  call s:CheckAttr('Search', 'fg', '#ffffff', '15')
  call s:CheckAttr('CurSearch', 'fg', '#1c1c1c', '234')
  call s:CheckAttr('IncSearch', 'bg', '#ffd75f', '221')
  call s:CheckAttr('Exception', 'fg', '#ff8787', '210')
  call s:CheckAttr('WarningMsg', 'fg', '#ffaf5f', '215')

  call s:CheckAttr('diffAdded', 'bg', '#233524', '22')
  call s:CheckAttr('diffRemoved', 'fg', '#ffafaf', '217')
  call s:CheckAttr('diffNewFile', 'bg', '#303030', '236')
  call s:CheckAttr('DiffChange', 'bg', '#233448', '17')
  call s:CheckAttr('DiffDelete', 'underline', '', '')
  call s:CheckAttr('DiffText', 'bold', '1', '1')
  call s:CheckAttr('StatusLineNC', 'fg', '#9e9e9e', '247')

  if has('nvim')
    call s:CheckAttr('NormalFloat', 'bg', '#262626', '235')
    call s:CheckAttr('FloatBorder', 'fg', '#a8a8a8', '248')
    call s:CheckAttr('DiagnosticError', 'fg', '#ff8787', '210')
    call s:CheckAttr('DiagnosticWarn', 'fg', '#ffd75f', '221')
    call s:CheckAttr('DiagnosticInfo', 'fg', '#87afd7', '110')
    call s:CheckAttr('DiagnosticHint', 'fg', '#87afaf', '109')
    call s:CheckAttr('DiagnosticOk', 'fg', '#87af5f', '107')
  endif
  if has('nvim-0.7')
    call assert_equal(hlID('VertSplit'), synIDtrans(hlID('WinSeparator')))
  endif
  if has('nvim-0.8')
    call s:CheckAttr('@diff.plus.diff', 'fg', '#afd787', '150')
    call s:CheckAttr('@diff.minus.diff', 'bg', '#412626', '52')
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
