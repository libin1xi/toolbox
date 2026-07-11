" Vim Code Light (color scheme)
" https://github.com/libinwa/vim-code-light

scriptencoding utf-8

if &t_Co < 256
    echohl ErrorMsg | echomsg '256 colors is required, t_Co:' &t_Co | echohl NONE
    finish
endif

set background=light
hi clear
if exists("syntax_on")
    syntax reset
endif
let g:colors_name="codelight"

" Highlighting function
fun! <sid>hi(group, fg, bg, attr, sp)
  if !empty(a:fg)
    exec "hi " . a:group . " guifg=" . a:fg.gui . " ctermfg=" . a:fg.cterm256
  endif
  if !empty(a:bg)
    exec "hi " . a:group . " guibg=" . a:bg.gui . " ctermbg=" . a:bg.cterm256
  endif
  if a:attr != ""
    exec "hi " . a:group . " gui=" . a:attr . " cterm=" . a:attr
  endif
  if !empty(a:sp)     " guisp is special color, for example, strikethrough.
    exec "hi " . a:group . " guisp=" . a:sp.gui
  endif
endfun
" Choose old or new name for Treesitter groups depending on Neovim version
fun! <sid>hiTS(g_new, g_old, fg, bg, attr, sp)
    call <sid>hi(has("nvim-0.8.0") ? a:g_new : a:g_old, a:fg, a:bg, a:attr, a:sp)
endfun

fun! <sid>hiTSlink(g_new, g_old, link)
    exec "hi! link " . (has("nvim-0.8.0") ? a:g_new : a:g_old) . " " . a:link
endfun


" Transparent background
if !exists("g:codelight_transparent")
    let g:codelight_transparent=0
endif
" Italicized comments
if !exists("g:codelight_italics")
    let g:codelight_italics=0
endif

" Basic colors:
let s:clrNone      = {'gui': 'NONE',    'cterm256': 'NONE'}
let s:clrBack      = {'gui': '#f2ffe6', 'cterm256': '255'}
let s:clrBack1     = {'gui': '#E9FCE1', 'cterm256': '255'}
let s:clrBack2     = {'gui': '#E0FADB', 'cterm256': '194'}
let s:clrBack3     = {'gui': '#ecfac8', 'cterm256': '230'}
let s:clrFront     = {'gui': '#406080', 'cterm256': '60'}
let s:clrFront1    = {'gui': '#264F78', 'cterm256': '24'}
let s:clrFront2    = {'gui': '#37516c', 'cterm256': '239'}

" General appearance colors:
let s:clrNormalWindow        = {'fg': s:clrFront, 'bg': s:clrBack}
if g:codelight_transparent 
  let s:clrNormalWindow      = {'fg': s:clrFront, 'bg': s:clrNone}
endif
let s:clrTabline             = { 'fg': s:clrFront1,                           'bg': {'gui': '#e7edd9', 'cterm256': '253'}}
let s:clrStatusLineNC        = { 'fg': s:clrFront1,                           'bg': {'gui': '#dae6da', 'cterm256': '253'}}
let s:clrStatusLine          = { 'fg': s:clrFront1,                           'bg': s:clrBack1}
let s:clrCursorLine          = { 'fg': {},                                    'bg': s:clrBack3}
let s:clrCursorLineNr        = { 'fg': s:clrFront,                            'bg': s:clrBack3}
let s:clrCursor              = { 'fg': s:clrFront1,                           'bg': {'gui': '#AEAFAD', 'cterm256': '145'}}
let s:clrLineNumber          = { 'fg': {'gui': '#acb6c0', 'cterm256': '249'}, 'bg': s:clrBack}
let s:clrSelection           = { 'fg': s:clrNone,                             'bg': {'gui': '#cef2aa', 'cterm256': '193'}}
let s:clrColorColumn         = { 'fg': {},                                    'bg': s:clrBack1}
let s:clrVertSplit           = { 'fg': {'gui': '#acb6c0', 'cterm256': '249'}, 'bg': s:clrBack2}
let s:clrModeMsg             = { 'fg': s:clrFront,                            'bg': {'gui': '#e7edd9', 'cterm256': '253'}}
let s:clrFold                = { 'fg': {'gui': '#6090c0', 'cterm256': '67'},  'bg': {'gui': '#daf2da', 'cterm256': '194'}}
let s:clrDiffAdd             = { 'fg': s:clrFront,                            'bg': {'gui': '#c8fac8', 'cterm256': '187'}}
let s:clrDiffChange          = { 'fg': s:clrFront,                            'bg': {'gui': '#86bed7', 'cterm256': '110'}}
let s:clrDiffDelete          = { 'fg': s:clrFront,                            'bg': {'gui': '#ffcccc', 'cterm256': '174'}}
let s:clrDiffText            = { 'fg': s:clrFront,                            'bg': {'gui': '#C5DFEE', 'cterm256': '116'}}
let s:clrSearch              = { 'fg': s:clrFront2,                           'bg': {'gui': '#ffb870', 'cterm256': '215'}}
let s:clrPopupWindow         = { 'fg': {'gui': '#BBBBBB', 'cterm256': '250'}, 'bg': {'gui': '#e6f2e6', 'cterm256': '255'}}
let s:clrPopupSelection      = { 'fg': {'gui': '#BBBBBB', 'cterm256': '250'}, 'bg': {'gui': '#cef2aa', 'cterm256': '193'}}
let s:clrPopupScrollbar      = { 'fg': {},                                    'bg': {'gui': '#e6f2e6', 'cterm256': '255'}}
let s:clrPopupScrollbarThumb = { 'fg': {},                                    'bg': {'gui': '#BBBBBB', 'cterm256': '250'}}

" Syntax colors:
let s:clrGray               = {'gui': '#808080', 'cterm256': '244'}
let s:clrSlateGrey          = {'gui': '#646695', 'cterm256': '60'}
let s:clrSteelBlue          = {'gui': '#2F8DD0', 'cterm256': '32'}
let s:clrBlueGreen          = {'gui': '#267f99', 'cterm256': '60'}
let s:clrBlue               = {'gui': '#0061C2', 'cterm256': '25'}
let s:clrDarkBlue           = {'gui': '#004C99', 'cterm256': '24'}
let s:clrLightBlue          = {'gui': '#0070E0', 'cterm256': '26'}
let s:clrSlateBlue          = {'gui': '#8250df', 'cterm256': '28'}
let s:clrGreen              = {'gui': '#6A9955', 'cterm256': '65'}
let s:clrLightGreen         = {'gui': '#B5CEA8', 'cterm256': '151'}
let s:clrLightLightGreen    = {'gui': '#c8fac8', 'cterm256': '194'}
let s:clrRed                = {'gui': '#f32a2a', 'cterm256': '196'}
let s:clrOrange             = {'gui': '#e87649', 'cterm256': '173'}
let s:clrLightRed           = {'gui': '#c74b4b', 'cterm256': '167'}
let s:clrYellowOrange       = {'gui': '#d19108', 'cterm256': '172'}
let s:clrYellow             = {'gui': '#ffff66', 'cterm256': '142'}
let s:clrBrown              = {'gui': '#74531f', 'cterm256': '142'}
let s:clrPink               = {'gui': '#ffcccc', 'cterm256': '169'}
let s:clrDarkPink           = {'gui': '#e39595', 'cterm256': '169'}
let s:clrPurple             = {'gui': '#c843bd', 'cterm256': '169'}
let s:clrSilver             = {'gui': '#ab9999', 'cterm256': '247'}

" UI (built-in)
"    <sid>hi(GROUP, FOREGROUND, BACKGROUND, ATTRIBUTE, SPECIAL)
call <sid>hi('Normal', s:clrNormalWindow.fg, s:clrNormalWindow.bg, 'none', {})
call <sid>hi('ColorColumn', s:clrColorColumn.fg, s:clrColorColumn.bg, 'none', {})
call <sid>hi('Cursor', s:clrCursor.fg, s:clrCursor.bg, 'none', {})
call <sid>hi('CursorLine', s:clrCursorLine.fg, s:clrCursorLine.bg, 'none', {})
hi! link CursorColumn CursorLine
call <sid>hi('Directory', s:clrBlue, s:clrNone, 'none', {})
call <sid>hi('DiffAdd', s:clrDiffAdd.fg, s:clrDiffAdd.bg, 'none', {})
call <sid>hi('DiffChange', s:clrDiffChange.fg, s:clrDiffChange.bg, 'none', {})
call <sid>hi('DiffDelete', s:clrDiffDelete.fg, s:clrDiffDelete.bg, 'none', {})
call <sid>hi('DiffText', s:clrDiffText.fg, s:clrDiffText.bg, 'none', {})
call <sid>hi('EndOfBuffer', s:clrLineNumber.fg, s:clrNormalWindow.bg, 'none', {})
call <sid>hi('ErrorMsg', s:clrRed, s:clrNormalWindow.bg, 'none', {})
call <sid>hi('VertSplit', s:clrVertSplit.fg, s:clrVertSplit.bg, 'none', {})
call <sid>hi('Folded', s:clrFold.fg, s:clrFold.bg, 'underline', {})
call <sid>hi('FoldColumn', s:clrLineNumber.fg, s:clrNormalWindow.bg, 'none', {})
call <sid>hi('SignColumn', {}, s:clrNormalWindow.bg, 'none', {})
call <sid>hi('LineNr', s:clrLineNumber.fg, s:clrLineNumber.bg, 'none', {})
call <sid>hi('CursorLineNr', s:clrCursorLineNr.fg, s:clrCursorLineNr.bg, 'none', {})
call <sid>hi('MatchParen', s:clrNone, s:clrCursor.bg, 'none', {})
call <sid>hi('ModeMsg', s:clrModeMsg.fg, s:clrModeMsg.bg, 'none', {})
hi! link MoreMsg ModeMsg
call <sid>hi('NonText', s:clrLineNumber.fg, s:clrNone, 'none', {})
call <sid>hi('Pmenu', s:clrPopupWindow.fg, s:clrPopupWindow.bg, 'none', {})
call <sid>hi('PmenuSel', s:clrPopupSelection.fg, s:clrPopupSelection.bg, 'none', {})
call <sid>hi('PmenuSbar', s:clrPopupScrollbar.fg, s:clrPopupScrollbar.bg, 'none', {})
call <sid>hi('PmenuThumb', s:clrPopupScrollbarThumb.fg, s:clrPopupScrollbarThumb.bg, 'none', {})
call <sid>hi('Question', s:clrBlue, s:clrNormalWindow.bg, 'none', {})
call <sid>hi('Search', s:clrSearch.fg, s:clrSearch.bg, 'none', {})
call <sid>hi('IncSearch', s:clrNone, s:clrYellow, 'none', {})
call <sid>hi('CurSearch', s:clrSearch.fg, s:clrYellow, 'none', {})
call <sid>hi('SpecialKey', s:clrLineNumber.fg, s:clrNone, 'none', {})
call <sid>hi('StatusLine', s:clrStatusLine.fg, s:clrStatusLine.bg, 'none', {})
call <sid>hi('StatusLineNC', s:clrStatusLineNC.fg, s:clrStatusLineNC.bg, 'none', {})
call <sid>hi('TabLine', s:clrTabline.fg, s:clrTabline.bg, 'none', {})
call <sid>hi('TabLineFill', s:clrNormalWindow.fg, s:clrTabline.bg, 'none', {})
call <sid>hi('TabLineSel', s:clrNormalWindow.fg, s:clrNormalWindow.bg, 'none', {})
call <sid>hi('Title', s:clrNone, s:clrNone, 'bold', {})
call <sid>hi('Visual', s:clrSelection.fg, s:clrSelection.bg, 'none', {})
hi! link VisualOS Visual
call <sid>hi('WarningMsg', s:clrOrange, s:clrNormalWindow.bg, 'none', {})
call <sid>hi('WildMenu', s:clrNone, s:clrSelection.bg, 'none', {})
call <sid>hi('netrwMarkFile', s:clrNormalWindow.fg, s:clrSelection.bg, 'none', {})

" Legacy groups for official git.vim and diff.vim syntax
hi! link diffAdded DiffAdd
hi! link diffChanged DiffChange
hi! link diffRemoved DiffDelete

if g:codelight_italics | call <sid>hi('Comment', s:clrGreen, {}, 'italic', {}) | else | call <sid>hi('Comment', s:clrGreen, {}, 'none', {}) | endif

" SYNTAX HIGHLIGHT (built-in)
call <sid>hi('Constant', s:clrBrown, {}, 'none', {})
call <sid>hi('String', s:clrOrange, {}, 'none', {})
call <sid>hi('Character', s:clrOrange, {}, 'none', {})
call <sid>hi('Number', s:clrBrown, {}, 'none', {})
call <sid>hi('Boolean', s:clrBrown, {}, 'none', {})
hi! link Float Number
call <sid>hi('Identifier', s:clrBrown, {}, 'none', {})
call <sid>hi('Function', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Statement', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Conditional', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Repeat', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Label', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Operator', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('Keyword', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Exception', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('PreProc', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Include', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Define', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Macro', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('PreCondit', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('Type', s:clrBlue, {}, 'none', {})
call <sid>hi('StorageClass', s:clrBlue, {}, 'none', {})
call <sid>hi('Structure', s:clrBlue, {}, 'none', {})
call <sid>hi('Typedef', s:clrBlue, {}, 'none', {})
call <sid>hi('Special', s:clrYellowOrange, {}, 'none', {})
call <sid>hi('SpecialChar', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('Tag', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('Delimiter', s:clrNormalWindow.fg, {}, 'none', {})
if g:codelight_italics | call <sid>hi('SpecialComment', s:clrGreen, {}, 'italic', {}) | else | call <sid>hi('SpecialComment', s:clrGreen, {}, 'none', {}) | endif
call <sid>hi('Debug', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('Underlined', s:clrNone, {}, 'underline', {})
call <sid>hi("Conceal", s:clrNormalWindow.fg, s:clrNormalWindow.bg, 'none', {})
call <sid>hi('Ignore', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('Error', s:clrRed, s:clrNormalWindow.bg, 'undercurl', s:clrRed)
call <sid>hi('Todo', s:clrNormalWindow.fg, s:clrYellow, 'none', {})
call <sid>hi('SpellBad', s:clrRed, s:clrNormalWindow.bg, 'undercurl', s:clrRed)
call <sid>hi('SpellCap', s:clrRed, s:clrNormalWindow.bg, 'undercurl', s:clrRed)
call <sid>hi('SpellRare', s:clrRed, s:clrNormalWindow.bg, 'undercurl', s:clrRed)
call <sid>hi('SpellLocal', s:clrRed, s:clrNormalWindow.bg, 'undercurl', s:clrRed)

" NEOVIM
" Make neovim specific groups load only on Neovim
if has("nvim")
    " nvim-treesitter/nvim-treesitter (github)
    call <sid>hiTSlink('@error', 'TSError', 'ErrorMsg')
    call <sid>hiTSlink('@punctuation.delimiter', 'TSPunctDelimiter', 'Delimiter')
    call <sid>hiTSlink('@punctuation.bracket', 'TSPunctBracket', 'Delimiter')
    call <sid>hiTSlink('@punctuation.special', 'TSPunctSpecial', 'Delimiter')
    " Constant
    call <sid>hiTS('@constant', 'TSConstant', s:clrBrown, {}, 'none', {})
    call <sid>hiTSlink('@constant.builtin', 'TSConstBuiltin', 'Constant')
    call <sid>hiTS('@constant.macro', 'TSConstMacro', s:clrBlueGreen, {}, 'none', {})
    call <sid>hiTSlink('@string', 'TSString', 'String')
    call <sid>hiTSlink('@string.regex', 'TSStringRegex', 'String')
    call <sid>hiTS('@string.escape', 'TSStringEscape', s:clrYellowOrange, {}, 'none', {})
    call <sid>hiTSlink('@character', 'TSCharacter', 'Character')
    call <sid>hiTSlink('@number', 'TSNumber', 'Number')
    call <sid>hiTS('@boolean', 'TSBoolean', s:clrBrown, {}, 'none', {})
    call <sid>hiTSlink('@float', 'TSFloat', 'Float')
    call <sid>hiTS('@annotation', 'TSAnnotation', s:clrBrown, {}, 'none', {})
    call <sid>hiTS('@attribute', 'TSAttribute', s:clrBlueGreen, {}, 'none', {})
    call <sid>hiTS('@namespace', 'TSNamespace', s:clrBlueGreen, {}, 'none', {})
    " Functions
    call <sid>hiTSlink('@function.builtin', 'TSFuncBuiltin', 'Function')
    call <sid>hiTSlink('@function', 'TSFunction','Function')
    call <sid>hiTSlink('@function.macro', 'TSFuncMacro','Function')
    call <sid>hiTS('@parameter', 'TSParameter', s:clrBrown, {}, 'none', {})
    call <sid>hiTS('@parameter.reference', 'TSParameterReference', s:clrBrown, {}, 'none', {})
    call <sid>hiTS('@method', 'TSMethod', s:clrSlateBlue, {}, 'none', {})
    call <sid>hiTS('@field', 'TSField', s:clrBrown, {}, 'none', {})
    call <sid>hiTS('@property', 'TSProperty', s:clrBrown, {}, 'none', {})
    call <sid>hiTS('@constructor', 'TSConstructor', s:clrBlueGreen, {}, 'none', {})
    " Keywords
    call <sid>hiTSlink('@conditional', 'TSConditional', 'Conditional')
    call <sid>hiTSlink('@repeat', 'TSRepeat', 'Repeat')
    call <sid>hiTS('@label', 'TSLabel', s:clrBrown, {}, 'none', {})
    call <sid>hiTS('@keyword', 'TSKeyword', s:clrBlue, {}, 'none', {})
    call <sid>hiTS('@keyword.function', 'TSKeywordFunction', s:clrBlue, {}, 'none', {})
    call <sid>hiTS('@keyword.operator', 'TSKeywordOperator', s:clrBlue, {}, 'none', {})
    call <sid>hiTS('@operator', 'TSOperator', s:clrNormalWindow.fg, {}, 'none', {})
    call <sid>hiTS('@exception', 'TSException', s:clrSlateBlue, {}, 'none', {})
    call <sid>hiTS('@type', 'TSType', s:clrBlueGreen, {}, 'none', {})
    call <sid>hiTSlink('@type.builtin', 'TSTypeBuiltin', 'Type')
    call <sid>hi('TSStructure', s:clrBrown, {}, 'none', {})
    call <sid>hiTSlink('@include', 'TSInclude', 'Include')
    " Variable
    call <sid>hiTS('@variable', 'TSVariable', s:clrBrown, {}, 'none', {})
    call <sid>hiTS('@variable.builtin', 'TSVariableBuiltin', s:clrBrown, {}, 'none', {})
    " Text
    call <sid>hiTS('@text', 'TSText', s:clrNormalWindow.fg, s:clrNone, 'bold', {})
    call <sid>hiTS('@text.strong', 'TSStrong', s:clrNormalWindow.fg, s:clrNone, 'bold', {})
    call <sid>hiTS('@text.emphasis', 'TSEmphasis', s:clrYellowOrange, s:clrNone, 'italic', {})
    call <sid>hiTSlink('@text.underline', 'TSUnderline', 'Underlined')
    call <sid>hiTS('@text.title', 'TSTitle', s:clrBlue, {}, 'bold', {})
    call <sid>hiTS('@text.literal', 'TSLiteral', s:clrOrange, {}, 'none', {})
    call <sid>hiTS('@text.uri', 'TSURI', s:clrOrange, {}, 'none', {})
    " Tags
    call <sid>hiTS('@tag', 'TSTag', s:clrBlue, {}, 'none', {})
    call <sid>hiTS('@tag.delimiter', 'TSTagDelimiter', s:clrGray, {}, 'none', {})

    " hrsh7th/nvim-cmp (github)
    call <sid>hi('CmpItemAbbrDeprecated', s:clrGray, {}, 'none', {})
    call <sid>hi('CmpItemAbbrMatch', s:clrBlue, {}, 'none', {})
    hi! link CmpItemAbbrMatchFuzzy CmpItemAbbrMatch
    call <sid>hi('CmpItemKindVariable', s:clrBrown, {}, 'none', {})
    call <sid>hi('CmpItemKindInterface', s:clrBrown, {}, 'none', {})
    call <sid>hi('CmpItemKindText', s:clrBrown, {}, 'none', {})
    call <sid>hi('CmpItemKindFunction', s:clrSlateBlue, {}, 'none', {})
    call <sid>hi('CmpItemKindMethod ', s:clrSlateBlue, {}, 'none', {})
    call <sid>hi('CmpItemKindKeyword', s:clrNormalWindow.fg, {}, 'none', {})
    call <sid>hi('CmpItemKindProperty', s:clrNormalWindow.fg, {}, 'none', {})
    call <sid>hi('CmpItemKindUnit', s:clrNormalWindow.fg, {}, 'none', {})
endif

" MARKDOWN (built-in)
call <sid>hi('markdownH1', s:clrBlue, {}, 'bold', {})
hi! link markdownH2 markdownH1
hi! link markdownH3 markdownH1
hi! link markdownH4 markdownH1
hi! link markdownH5 markdownH1
hi! link markdownH6 markdownH1
call <sid>hi('markdownHeadingDelimiter', s:clrBlue, {}, 'none', {})
call <sid>hi('markdownBold', s:clrBlue, {}, 'bold', {})
call <sid>hi('markdownRule', s:clrBlue, {}, 'bold', {})
call <sid>hi('markdownCode', s:clrOrange, {}, 'none', {})
hi! link markdownCodeDelimiter markdownCode
call <sid>hi('markdownFootnote', s:clrOrange, {}, 'none', {})
hi! link markdownFootnoteDefinition markdownFootnote
call <sid>hi('markdownUrl', s:clrSteelBlue, {}, 'underline', {})
call <sid>hi('markdownLinkText', s:clrOrange, {}, 'none', {})
call <sid>hi('markdownEscape', s:clrYellowOrange, {}, 'none', {})

" ASCIIDOC (built-in)
call <sid>hi("asciidocAttributeEntry", s:clrYellowOrange, {}, 'none', {})
call <sid>hi("asciidocAttributeList", s:clrSlateBlue, {}, 'none', {})
call <sid>hi("asciidocAttributeRef", s:clrYellowOrange, {}, 'none', {})
call <sid>hi("asciidocHLabel", s:clrBlue, {}, 'bold', {})
call <sid>hi("asciidocListingBlock", s:clrOrange, {}, 'none', {})
call <sid>hi("asciidocMacroAttributes", s:clrYellowOrange, {}, 'none', {})
call <sid>hi("asciidocOneLineTitle", s:clrBlue, {}, 'bold', {})
call <sid>hi("asciidocPassthroughBlock", s:clrBlue, {}, 'none', {})
call <sid>hi("asciidocQuotedMonospaced", s:clrOrange, {}, 'none', {})
call <sid>hi("asciidocTriplePlusPassthrough", s:clrSlateBlue, {}, 'none', {})
call <sid>hi("asciidocMacro", s:clrSlateBlue, {}, 'none', {})
call <sid>hi("asciidocAdmonition", s:clrOrange, {}, 'none', {})
call <sid>hi("asciidocQuotedEmphasized", s:clrBlue, {}, 'italic', {})
call <sid>hi("asciidocQuotedEmphasized2", s:clrBlue, {}, 'italic', {})
call <sid>hi("asciidocQuotedEmphasizedItalic", s:clrBlue, {}, 'italic', {})
hi! link asciidocBackslash Keyword
hi! link asciidocQuotedBold markdownBold
hi! link asciidocQuotedMonospaced2 asciidocQuotedMonospaced
hi! link asciidocQuotedUnconstrainedBold asciidocQuotedBold
hi! link asciidocQuotedUnconstrainedEmphasized asciidocQuotedEmphasized
hi! link asciidocURL markdownUrl

" JSON (built-in)
call <sid>hi('jsonKeyword', s:clrBrown, {}, 'none', {})
call <sid>hi('jsonEscape', s:clrYellowOrange, {}, 'none', {})
call <sid>hi('jsonNull', s:clrBlue, {}, 'none', {})
call <sid>hi('jsonBoolean', s:clrBlue, {}, 'none', {})

" HTML (built-in)
call <sid>hi('htmlTag', s:clrGray, {}, 'none', {})
call <sid>hi('htmlEndTag', s:clrGray, {}, 'none', {})
call <sid>hi('htmlTagName', s:clrBlue, {}, 'none', {})
hi! link htmlSpecialTagName htmlTagName
call <sid>hi('htmlArg', s:clrBrown, {}, 'none', {})

" PHP (built-in)
call <sid>hi('phpClass', s:clrBlueGreen, {}, 'none', {})
hi! link phpUseClass phpClass
hi! link phpStaticClasses phpClass
call <sid>hi('phpMethod', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('phpFunction', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('phpInclude', s:clrBlue, {}, 'none', {})
call <sid>hi('phpRegion', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('phpMethodsVar', s:clrBrown, {}, 'none', {})

" CSS (built-in)
call <sid>hi('cssBraces', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('cssInclude', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('cssTagName', s:clrBlue, {}, 'none', {})
call <sid>hi('cssClassName', s:clrYellowOrange, {}, 'none', {})
call <sid>hi('cssPseudoClass', s:clrYellowOrange, {}, 'none', {})
call <sid>hi('cssPseudoClassId', s:clrOrange, {}, 'none', {})
call <sid>hi('cssPseudoClassLang', s:clrYellowOrange, {}, 'none', {})
call <sid>hi('cssIdentifier', s:clrYellowOrange, {}, 'none', {})
call <sid>hi('cssProp', s:clrBrown, {}, 'none', {})
call <sid>hi('cssDefinition', s:clrBrown, {}, 'none', {})
call <sid>hi('cssAttr', s:clrOrange, {}, 'none', {})
call <sid>hi('cssAttrRegion', s:clrOrange, {}, 'none', {})
call <sid>hi('cssColor', s:clrOrange, {}, 'none', {})
call <sid>hi('cssFunction', s:clrBrown, {}, 'none', {})
call <sid>hi('cssFunctionName', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('cssVendor', s:clrOrange, {}, 'none', {})
call <sid>hi('cssValueNumber', s:clrOrange, {}, 'none', {})
call <sid>hi('cssValueLength', s:clrLightGreen, {}, 'none', {})
call <sid>hi('cssUnitDecorators', s:clrLightGreen, {}, 'none', {})
call <sid>hi('cssStyle', s:clrBrown, {}, 'none', {})
call <sid>hi('cssImportant', s:clrBlue, {}, 'none', {})
call <sid>hi('cssSelectorOp', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('cssKeyFrameProp2', s:clrLightGreen, {}, 'none', {})

" JavaScript:
call <sid>hi('jsVariableDef', s:clrBrown, {}, 'none', {})
call <sid>hi('jsFuncArgs', s:clrBrown, {}, 'none', {})
call <sid>hi('jsFuncBlock', s:clrBrown, {}, 'none', {})
call <sid>hi('jsRegexpString', s:clrLightRed, {}, 'none', {})
call <sid>hi('jsThis', s:clrBlue, {}, 'none', {})
call <sid>hi('jsOperatorKeyword', s:clrBlue, {}, 'none', {})
call <sid>hi('jsDestructuringBlock', s:clrBrown, {}, 'none', {})
call <sid>hi('jsObjectKey', s:clrBrown, {}, 'none', {})
call <sid>hi('jsGlobalObjects', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('jsModuleKeyword', s:clrBrown, {}, 'none', {})
call <sid>hi('jsClassDefinition', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('jsClassKeyword', s:clrBlue, {}, 'none', {})
call <sid>hi('jsExtendsKeyword', s:clrBlue, {}, 'none', {})
call <sid>hi('jsExportDefault', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('jsFuncCall', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('jsObjectValue', s:clrBrown, {}, 'none', {})
call <sid>hi('jsParen', s:clrBrown, {}, 'none', {})
call <sid>hi('jsObjectProp', s:clrBrown, {}, 'none', {})
call <sid>hi('jsIfElseBlock', s:clrBrown, {}, 'none', {})
call <sid>hi('jsParenIfElse', s:clrBrown, {}, 'none', {})
call <sid>hi('jsSpreadOperator', s:clrBrown, {}, 'none', {})
call <sid>hi('jsSpreadExpression', s:clrBrown, {}, 'none', {})

" Vue:
call <sid>hi('VueComponentName', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('VueValue', s:clrBrown, {}, 'none', {})
call <sid>hi('VueBrace', s:clrYellowOrange, {}, 'none', {})
call <sid>hi('VueExpression', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('VueTag', s:clrBrown, {}, 'none', {})
call <sid>hi('VueKey', s:clrSlateBlue, {}, 'none', {})

" Typescript:
call <sid>hi('typescriptLabel', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptTry', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptExceptions', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptBraces', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('typescriptEndColons', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptParens', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('typescriptDocTags', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptDocComment', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptLogicSymbols', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptImport', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptBOM', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptVariableDeclaration', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptVariable', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptExport', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptAliasDeclaration', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptAliasKeyword', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptClassName', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptAccessibilityModifier', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptOperator', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptArrowFunc', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptMethodAccessor', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptMember', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptTypeReference', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptDefault', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptTemplateSB', s:clrYellowOrange, {}, 'none', {})
call <sid>hi('typescriptArrowFuncArg', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptParamImpl', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptFuncComma', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptCastKeyword', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptCall', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptCase', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptReserved', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptDefault', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptDecorator', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptPredefinedType', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptClassHeritage', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptClassExtends', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptClassKeyword', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptBlock', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptDOMDocProp', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptTemplateSubstitution', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptClassBlock', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptFuncCallArg', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptIndexExpr', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptConditionalParen', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptArray', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptES6SetProp', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptObjectLiteral', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptTypeParameter', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptEnumKeyword', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptEnum', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptLoopParen', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptParenExp', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptModule', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptAmbientDeclaration', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptModule', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptFuncTypeArrow', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptInterfaceHeritage', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptInterfaceName', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptInterfaceKeyword', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptInterfaceExtends', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptGlobal', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('typescriptAsyncFuncKeyword', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptFuncKeyword', s:clrBlue, {}, 'none', {})
call <sid>hi('typescriptGlobalMethod', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptPromiseMethod', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('typescriptIdentifierName', s:clrBrown, {}, 'none', {})
call <sid>hi('typescriptCacheMethod', s:clrSlateBlue, {}, 'none', {})

" XML:
call <sid>hi('xmlTag', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('xmlTagName', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('xmlEndTag', s:clrBlueGreen, {}, 'none', {})

" Ruby:
call <sid>hi('rubyClassNameTag', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('rubyClassName', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('rubyModuleName', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('rubyConstant', s:clrBlueGreen, {}, 'none', {})

" Golang:
call <sid>hi('goPackage', s:clrBlue, {}, 'none', {})
call <sid>hi('goImport', s:clrBlue, {}, 'none', {})
call <sid>hi('goVar', s:clrBlue, {}, 'none', {})
call <sid>hi('goConst', s:clrBrown, {}, 'none', {})
call <sid>hi('goStatement', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('goType', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('goSignedInts', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('goUnsignedInts', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('goFloats', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('goComplexes', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('goBuiltins', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('goBoolean', s:clrBrown, {}, 'none', {})
call <sid>hi('goPredefinedIdentifiers', s:clrBlue, {}, 'none', {})
call <sid>hi('goTodo', s:clrGreen, {}, 'none', {})
call <sid>hi('goDeclaration', s:clrBlue, {}, 'none', {})
call <sid>hi('goDeclType', s:clrBlue, {}, 'none', {})
call <sid>hi('goTypeDecl', s:clrBlue, {}, 'none', {})
call <sid>hi('goTypeName', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('goVarAssign', s:clrBrown, {}, 'none', {})
call <sid>hi('goVarDefs', s:clrBrown, {}, 'none', {})
call <sid>hi('goReceiver', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('goReceiverType', s:clrNormalWindow.fg, {}, 'none', {})
call <sid>hi('goFunctionCall', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('goMethodCall', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('goSingleDecl', s:clrBrown, {}, 'none', {})

" Python:
call <sid>hi('pythonStatement', s:clrBlue, {}, 'none', {})
call <sid>hi('pythonOperator', s:clrBlue, {}, 'none', {})
call <sid>hi('pythonException', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('pythonExClass', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('pythonBuiltinObj', s:clrBrown, {}, 'none', {})
call <sid>hi('pythonBuiltinType', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('pythonBoolean', s:clrBrown, {}, 'none', {})
call <sid>hi('pythonNone', s:clrBlue, {}, 'none', {})
call <sid>hi('pythonTodo', s:clrBlue, {}, 'none', {})
call <sid>hi('pythonClassVar', s:clrBlue, {}, 'none', {})
call <sid>hi('pythonClassDef', s:clrBlueGreen, {}, 'none', {})

" TeX:
call <sid>hi('texStatement', s:clrBlue, {}, 'none', {})
call <sid>hi('texBeginEnd', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('texBeginEndName', s:clrBrown, {}, 'none', {})
call <sid>hi('texOption', s:clrBrown, {}, 'none', {})
call <sid>hi('texBeginEndModifier', s:clrBrown, {}, 'none', {})
call <sid>hi('texDocType', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('texDocTypeArgs', s:clrBrown, {}, 'none', {})

" GIT (built-in)
call <sid>hi('gitcommitHeader', s:clrGray, {}, 'none', {})
call <sid>hi('gitcommitOnBranch', s:clrGray, {}, 'none', {})
call <sid>hi('gitcommitBranch', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('gitcommitComment', s:clrGray, {}, 'none', {})
call <sid>hi('gitcommitSelectedType', s:clrGreen, {}, 'none', {})
hi! link gitcommitSelectedFile gitcommitSelectedType
call <sid>hi('gitcommitDiscardedType', s:clrRed, {}, 'none', {})
hi! link gitcommitDiscardedFile gitcommitDiscardedType
hi! link gitcommitOverflow gitcommitDiscardedType
call <sid>hi('gitcommitSummary', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('gitcommitBlank', s:clrSlateBlue, {}, 'none', {})

" Lua:
call <sid>hi('luaFuncCall', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('luaFuncArgName', s:clrBrown, {}, 'none', {})
call <sid>hi('luaFuncKeyword', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('luaLocal', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('luaBuiltIn', s:clrBlue, {}, 'none', {})

" SH:
call <sid>hi('shDeref', s:clrBrown, {}, 'none', {})
call <sid>hi('shVariable', s:clrBrown, {}, 'none', {})

" SQL:
call <sid>hi('sqlKeyword', s:clrSlateBlue, {}, 'none', {})
call <sid>hi('sqlFunction', s:clrYellowOrange, {}, 'none', {})
call <sid>hi('sqlOperator', s:clrSlateBlue, {}, 'none', {})

" YAML:
call <sid>hi('yamlKey', s:clrBlue, {}, 'none', {})
call <sid>hi('yamlConstant', s:clrBrown, {}, 'none', {})

" C++:
call <sid>hi('CTagsClass', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('CTagsStructure', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('CTagsNamespace', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('CTagsGlobalVariable', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('CTagsDefinedName ', s:clrBlue, {}, 'none', {})
highlight def link CTagsFunction Function
highlight def link CTagsMember Identifier

" C++ color_coded
call <sid>hi('StructDecl', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('UnionDecl', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('ClassDecl', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('TypeRef', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('TypedefDecl', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('TypeAliasDecl', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('EnumDecl', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('TemplateTypeParameter', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('TypeAliasTemplateDecl', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('ClassTemplate', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('ClassTemplatePartialSpecialization', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('FunctionTemplate', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('TemplateRef', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('TemplateTemplateParameter', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('UsingDeclaration', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('MemberRef', s:clrBrown, {}, 'italic', {})
call <sid>hi('MemberRefExpr', s:clrSlateBlue, {}, 'italic', {})
call <sid>hi('Namespace', s:clrSilver, {}, 'none', {})
call <sid>hi('NamespaceRef', s:clrSilver, {}, 'none', {})
call <sid>hi('NamespaceAlias', s:clrSilver, {}, 'none', {})

" C++ lsp-cxx-highlight
call <sid>hi('LspCxxHlSymClass', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('LspCxxHlSymStruct', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('LspCxxHlSymEnum', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('LspCxxHlSymTypeAlias', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('LspCxxHlSymTypeParameter', s:clrBlueGreen, {}, 'none', {})
call <sid>hi('LspCxxHlSymConcept', s:clrBlueGreen, {}, 'italic', {})
call <sid>hi('LspCxxHlSymNamespace', s:clrSilver, {}, 'none', {})

" Coc Explorer:
call <sid>hi('CocHighlightText', {}, s:clrSelection.bg, 'none', {})
call <sid>hi('CocExplorerIndentLine', s:clrCursor.fg, {}, 'none', {})
call <sid>hi('CocInlayHint', s:clrLineNumber.fg, {}, 'none', {})
