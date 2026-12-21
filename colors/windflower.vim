" Windflower, a dark colorscheme for Vim and Neovim inspired by RailsCasts.

set background=dark
hi clear
if exists('g:syntax_on')
  syntax reset
endif
let g:colors_name = 'windflower'

" Define both color modes so the editor can switch without reloading the theme.

" General
hi Normal                    guifg=#e4e4e4 guibg=#1c1c1c ctermfg=254 ctermbg=234
hi Search                    guifg=#ffffff guibg=#5f5f87 ctermfg=15 ctermbg=60
hi CurSearch                 guifg=#1c1c1c guibg=#ffd75f ctermfg=234 ctermbg=221 cterm=none gui=none
hi! link IncSearch CurSearch
hi Visual                    guibg=#5f5f87 ctermbg=60
hi LineNr                    guifg=#878787 ctermfg=102
hi Cursor                    guifg=#000000 guibg=#ffffff ctermfg=0 ctermbg=15
hi CursorLine                guibg=#262626 ctermbg=235 cterm=none gui=none
hi CursorLineNr              guifg=#a8a8a8 ctermfg=248
hi VertSplit                 guifg=#444444 guibg=#444444 ctermfg=238 ctermbg=238
hi SignColumn                guifg=#ffffff guibg=#1c1c1c ctermfg=15 ctermbg=234
hi FoldColumn                guifg=#ffffff ctermfg=15
hi ColorColumn               guibg=#262626 ctermbg=235
hi CursorColumn              guibg=#262626 ctermbg=235
hi Folded                    guifg=#ffffff guibg=#444444 ctermfg=15 ctermbg=238
hi NonText                   guifg=#767676 ctermfg=243
hi SpecialKey                guifg=#767676 ctermfg=243
hi Special                   guifg=#00af87 ctermfg=36
hi Directory                 guifg=#008787 ctermfg=30

" Neovim 0.7 renamed VertSplit and uses it for both split directions.
if has('nvim-0.7')
  hi! link WinSeparator VertSplit
endif

" Popup menu
hi Pmenu                     guifg=#ffffff guibg=#444444 ctermfg=15 ctermbg=238
hi PmenuSel                  guifg=#000000 guibg=#87af5f ctermfg=0 ctermbg=107
hi PmenuSbar                 guifg=#ffffff guibg=#5f5f87 ctermfg=15 ctermbg=60
hi PmenuThumb                guifg=#ffffff guibg=#a8a8a8 ctermfg=15 ctermbg=248

" Neovim floating windows and diagnostics
if has('nvim')
  hi NormalFloat             guifg=#e4e4e4 guibg=#262626 ctermfg=254 ctermbg=235
  hi FloatBorder             guifg=#a8a8a8 guibg=#262626 ctermfg=248 ctermbg=235
  hi DiagnosticError         guifg=#ff8787 ctermfg=210
  hi DiagnosticWarn          guifg=#ffd75f ctermfg=221
  hi DiagnosticInfo          guifg=#87afd7 ctermfg=110
  hi DiagnosticHint          guifg=#87afaf ctermfg=109
  hi DiagnosticOk            guifg=#87af5f ctermfg=107
endif

" Status line
hi User1                     guifg=#eeeeee guibg=#626262 ctermfg=255 ctermbg=241
hi User2                     guifg=#ffaf00 guibg=#626262 ctermfg=214 ctermbg=241
hi User3                     guifg=#5fff00 guibg=#626262 ctermfg=82 ctermbg=241
hi User4                     guifg=#870000 guibg=#626262 ctermfg=88 ctermbg=241
hi User5                     guifg=#e4e4e4 guibg=#626262 ctermfg=254 ctermbg=241
hi User6                     guifg=#e4e4e4 guibg=#626262 ctermfg=254 ctermbg=241
hi StatusLine                guifg=#e4e4e4 guibg=#626262 ctermfg=254 ctermbg=241
hi StatusLineNC              guifg=#9e9e9e guibg=#303030 ctermfg=247 ctermbg=236 cterm=none gui=none

" Syntax
hi Comment                   guifg=#af875f ctermfg=137
hi Todo                      guifg=#d75f00 guibg=#303030 ctermfg=166 ctermbg=236
hi Error                     guifg=#ffd700 guibg=#870000 ctermfg=220 ctermbg=88
hi Exception                 guifg=#ff8787 ctermfg=210
hi WarningMsg                guifg=#ffaf5f ctermfg=215

hi Statement                 guifg=#d78700 ctermfg=172
hi Keyword                   guifg=#d78700 ctermfg=172
hi StorageClass              guifg=#d78700 ctermfg=172
hi Constant                  guifg=#d78700 ctermfg=172
hi Structure                 guifg=#d78700 ctermfg=172

hi Type                      guifg=#d75f5f ctermfg=167
hi Typedef                   guifg=#d75f5f ctermfg=167

hi PreProc                   guifg=#ff8700 ctermfg=208
hi Macro                     guifg=#ff8700 ctermfg=208

hi Identifier                guifg=#87afaf ctermfg=109
hi Boolean                   guifg=#87afd7 ctermfg=110
hi Number                    guifg=#87afd7 ctermfg=110
hi String                    guifg=#87af5f ctermfg=107

hi Function                  guifg=#ffd75f ctermfg=221

hi Operator                  guifg=#9e9e9e ctermfg=247
hi Delimiter                 guifg=#9e9e9e ctermfg=247
hi Title                     guifg=#d78700 ctermfg=172

" Diffs
hi DiffAdd                   guifg=#afd787 guibg=#233524 ctermfg=150 ctermbg=22
hi DiffDelete                guifg=#ffafaf guibg=#412626 ctermfg=217 ctermbg=52 cterm=none gui=none
hi DiffChange                guifg=#afd7ff guibg=#233448 ctermfg=153 ctermbg=17
hi DiffText                  guifg=#ffd75f guibg=#54431f ctermfg=221 ctermbg=58 cterm=bold gui=bold

" Use the same colors in patch files and diff windows.
hi diffFile                  guifg=#87afd7 guibg=#303030 ctermfg=110 ctermbg=236 cterm=none gui=none
hi! link diffOldFile diffFile
hi! link diffNewFile diffFile
hi! link diffAdded DiffAdd
hi! link diffRemoved DiffDelete
hi! link diffChanged DiffChange

if has('nvim-0.8')
  hi! link @string.special.path.diff diffFile
  hi! link @diff.plus.diff DiffAdd
  hi! link @diff.minus.diff DiffDelete
  hi! link @diff.delta.diff DiffChange
endif

" Mail
hi mailEmail                 guifg=#87af5f ctermfg=107 cterm=underline gui=underline
hi mailHeaderKey             guifg=#ffd75f ctermfg=221
hi mailSubject               guifg=#ffd75f ctermfg=221

" Spell
hi SpellBad                  guifg=#d70000 guibg=NONE ctermfg=160 ctermbg=none cterm=underline gui=underline
hi SpellRare                 guifg=#d75f87 ctermfg=168 cterm=underline gui=underline
hi SpellCap                  guifg=#d7d7ff ctermfg=189 cterm=underline gui=underline
hi SpellLocal                guifg=#00ffff ctermfg=51 cterm=underline gui=underline
hi MatchParen                guifg=#ffffff guibg=#005f5f ctermfg=15 ctermbg=23

" XML and HTML
hi xmlTag                    guifg=#d7af5f ctermfg=179
hi xmlTagName                guifg=#d7af5f ctermfg=179
hi xmlEndTag                 guifg=#d7af5f ctermfg=179
hi htmlTag                   guifg=#d7af5f ctermfg=179
hi htmlTagName               guifg=#d7af5f ctermfg=179
hi htmlEndTag                guifg=#d7af5f ctermfg=179

" Checkboxes
hi checkbox                  guifg=#3a3a3a ctermfg=237
hi checkboxDone              guifg=#5fff00 ctermfg=82 cterm=underline gui=underline
hi checkboxNotDone           guifg=#005fd7 ctermfg=26 cterm=underline gui=underline

" C and C++
hi cppAccess                 guifg=#ff5f00 ctermfg=202
hi cppStatement              guifg=#af5f5f ctermfg=131

hi cCustomClass              guifg=#5f8700 ctermfg=64
hi cCustomOperator           guifg=#9e9e9e ctermfg=247
hi cCustomFunc               guifg=#ffaf00 ctermfg=214
hi cCustomTemplateClass      guifg=#00afd7 ctermfg=38
hi cCustomTemplateFunc       guifg=#00afd7 ctermfg=38
hi cCustomTemplate           guifg=#00afd7 ctermfg=38
hi cTemplateDeclare          guifg=#00afd7 ctermfg=38
hi cTemplateOperatorDeclare  guifg=#00afd7 ctermfg=38

hi cppSTLnamespace           guifg=#5f8700 ctermfg=64
hi cppSTLbool                guifg=#8787ff ctermfg=105
hi cppSTLconstant            guifg=#8787ff ctermfg=105
hi cppSTLexception           guifg=#8787ff ctermfg=105

" Ruby
hi rubyTodo                  guifg=#d75f5f ctermfg=167
hi rubyClass                 guifg=#ffffff ctermfg=15
hi rubyConstant              guifg=#d75f5f ctermfg=167
hi rubyInterpolation         guifg=#ffffff ctermfg=15
hi rubyBlockParameter        guifg=#d7d7ff ctermfg=189
hi rubyPseudoVariable        guifg=#ffd75f ctermfg=221
hi rubyStringDelimiter       guifg=#87af5f ctermfg=107
hi rubyInstanceVariable      guifg=#d7d7ff ctermfg=189
hi rubyPredefinedConstant    guifg=#d75f5f ctermfg=167
hi rubyLocalVariableOrMethod guifg=#d7d7ff ctermfg=189

" Python
hi pythonExceptions          guifg=#ffaf87 ctermfg=216
hi pythonDoctest             guifg=#8787ff ctermfg=105
hi pythonDoctestValue        guifg=#87d7af ctermfg=115

" Indent for nathanaelkane/vim-indent-guides
hi IndentGuidesOdd           guibg=#303030 ctermbg=236
hi IndentGuidesEven          guibg=#444444 ctermbg=238
