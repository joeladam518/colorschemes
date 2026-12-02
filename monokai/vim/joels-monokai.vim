" Name:        Joel's Monokai
" Description: Custom dark Monokai-inspired colorscheme for Vim and Neovim
" Author:      Joel Haker

set background=dark

hi clear
if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'joels-monokai'

" Palette: [gui_hex, cterm_256]
let s:none            = ['NONE',    'NONE']

let s:bg              = ['#222222', 235]
let s:bg_gutter       = ['#1E1E1E', 234]
let s:bg_line         = ['#242424', 235]
let s:bg_chrome       = ['#1A1A1A', 234]
let s:bg_pmenu        = ['#2B2B2B', 235]
let s:bg_float        = ['#1E1E1E', 234]
let s:bg_selection    = ['#4B313A', 52]
let s:bg_search       = ['#155221', 22]
let s:bg_incsearch    = ['#32593D', 23]
let s:bg_caret_ident  = ['#4B4D4D', 239]
let s:bg_caret_write  = ['#40332B', 237]
let s:bg_brace        = ['#3B514D', 238]
let s:bg_folded       = ['#3A3A3A', 237]
let s:bg_inlay        = ['#2F2F2F', 236]
let s:bg_warn         = ['#45413A', 238]
let s:bg_error        = ['#4B1515', 52]
let s:bg_diff_add     = ['#294436', 22]
let s:bg_diff_change  = ['#12404B', 23]
let s:bg_diff_text    = ['#1D5665', 24]
let s:bg_diff_delete  = ['#450505', 52]

let s:fg              = ['#C8C8C8', 251]
let s:fg_var          = ['#DCDCDC', 253]
let s:fg_param        = ['#E5DCDC', 254]
let s:fg_ident        = ['#D5D5D5', 252]
let s:fg_prop         = ['#EEEEEE', 255]
let s:fg_self         = ['#A0A0A0', 247]
let s:fg_punct        = ['#909090', 246]
let s:fg_tag_punct    = ['#999999', 246]
let s:fg_comment      = ['#78736E', 243]
let s:fg_doc          = ['#808080', 244]
let s:fg_shebang      = ['#959595', 246]
let s:fg_unused       = ['#727072', 243]
let s:fg_lineno       = ['#606366', 241]
let s:fg_lineno_cur   = ['#A4A3A3', 248]
let s:fg_guide        = ['#373737', 237]
let s:fg_guide_active = ['#505050', 239]
let s:fg_border       = ['#43474A', 238]

let s:pink            = ['#FC618D', 204]
let s:green           = ['#8FDC8F', 114]
let s:green_bright    = ['#A7E22E', 148]
let s:green_light     = ['#A9DC76', 149]
let s:green_muted     = ['#5FAF5F', 71]
let s:green_pseudo    = ['#5FAF00', 70]
let s:cyan            = ['#78DCE8', 117]
let s:cyan_light      = ['#96E1EB', 117]
let s:yellow          = ['#E6DA74', 186]
let s:yellow_brace    = ['#FFEF28', 226]
let s:amber           = ['#FFAF00', 214]
let s:purple          = ['#AB9DF2', 141]
let s:purple_muted    = ['#9876AA', 139]
let s:orange          = ['#DC9867', 173]
let s:orange_bright   = ['#FC9867', 209]
let s:orange_coral    = ['#FD9353', 209]
let s:orange_peach    = ['#F0B070', 215]
let s:orange_dark     = ['#D75F00', 166]
let s:orange_todo     = ['#FF8700', 208]
let s:blue            = ['#73B9F0', 111]
let s:blue_muted      = ['#6897BB', 67]
let s:blue_bright     = ['#50AFFF', 75]
let s:blue_link       = ['#287BDE', 32]
let s:red             = ['#DC322C', 160]
let s:red_error       = ['#BC3F3C', 131]
let s:red_crimson     = ['#D1243B', 161]
let s:warn_stripe     = ['#BE9117', 136]
let s:info            = ['#AEAE80', 144]
let s:typo            = ['#659C6B', 71]

let s:vcs_added       = ['#C3E887', 150]
let s:vcs_modified    = ['#80CBC4', 116]
let s:vcs_deleted     = ['#F77669', 210]
let s:vcs_merged      = ['#C792EA', 176]

function! s:hi(group, fg, bg, attr, sp) abort
  let l:cmd = 'highlight ' . a:group
  let l:cmd .= ' guifg=' . a:fg[0] . ' ctermfg=' . a:fg[1]
  let l:cmd .= ' guibg=' . a:bg[0] . ' ctermbg=' . a:bg[1]

  if empty(a:attr)
    let l:cmd .= ' gui=NONE cterm=NONE'
  else
    let l:cmd .= ' gui=' . a:attr . ' cterm=' . substitute(a:attr, 'undercurl', 'underline', 'g')
  endif

  if a:sp[0] !=# 'NONE'
    let l:cmd .= ' guisp=' . a:sp[0]
  endif

  execute l:cmd
endfunction

" ---------------------------------------------------------------------------
" Editor UI
" ---------------------------------------------------------------------------
call s:hi('Normal',         s:fg,            s:bg,           '',          s:none)
call s:hi('NormalNC',       s:fg,            s:bg,           '',          s:none)
call s:hi('NormalFloat',    s:fg_var,        s:bg_float,     '',          s:none)
call s:hi('FloatBorder',    s:fg_border,     s:bg_float,     '',          s:none)
call s:hi('FloatTitle',     s:orange_coral,  s:bg_float,     'bold',      s:none)

call s:hi('Cursor',         s:bg,            s:fg_var,       '',          s:none)
call s:hi('lCursor',        s:bg,            s:fg_var,       '',          s:none)
call s:hi('CursorIM',       s:bg,            s:fg_var,       '',          s:none)
call s:hi('CursorLine',     s:none,          s:bg_line,      '',          s:none)
call s:hi('CursorColumn',   s:none,          s:bg_line,      '',          s:none)
call s:hi('ColorColumn',    s:none,          s:bg_gutter,    '',          s:none)

call s:hi('LineNr',         s:fg_lineno,     s:bg_gutter,    '',          s:none)
call s:hi('CursorLineNr',   s:fg_lineno_cur, s:bg_line,      'bold',      s:none)
call s:hi('SignColumn',     s:fg_lineno,     s:bg_gutter,    '',          s:none)
call s:hi('FoldColumn',     s:fg_doc,        s:bg_gutter,    '',          s:none)
call s:hi('Folded',         s:fg_doc,        s:bg_folded,    'italic',    s:none)

call s:hi('VertSplit',      s:fg_guide,      s:bg,           '',          s:none)
call s:hi('WinSeparator',   s:fg_guide,      s:bg,           '',          s:none)
call s:hi('StatusLine',     s:fg_var,        s:bg_chrome,    '',          s:none)
call s:hi('StatusLineNC',   s:fg_comment,    s:bg_chrome,    '',          s:none)
call s:hi('TabLine',        s:fg_punct,      s:bg_chrome,    '',          s:none)
call s:hi('TabLineFill',    s:fg_punct,      s:bg_chrome,    '',          s:none)
call s:hi('TabLineSel',     s:fg_var,        s:bg,           'bold',      s:none)
call s:hi('WinBar',         s:fg_var,        s:bg_gutter,    'bold',      s:none)
call s:hi('WinBarNC',       s:fg_comment,    s:bg_gutter,    '',          s:none)

call s:hi('Pmenu',          s:fg_var,        s:bg_pmenu,     '',          s:none)
call s:hi('PmenuSel',       s:fg_prop,       s:bg_selection, 'bold',      s:none)
call s:hi('PmenuSbar',      s:none,          s:bg_gutter,    '',          s:none)
call s:hi('PmenuThumb',     s:none,          s:fg_comment,   '',          s:none)
call s:hi('WildMenu',       s:fg_prop,       s:bg_selection, 'bold',      s:none)

call s:hi('Visual',         s:none,          s:bg_selection, '',          s:none)
call s:hi('VisualNOS',      s:none,          s:bg_selection, '',          s:none)
call s:hi('Search',         s:fg_prop,       s:bg_search,    '',          s:none)
call s:hi('IncSearch',      s:fg_prop,       s:bg_incsearch, 'bold',      s:none)
call s:hi('CurSearch',      s:fg_prop,       s:bg_incsearch, 'bold',      s:none)
call s:hi('Substitute',     s:fg_prop,       s:bg_selection, 'bold',      s:none)
call s:hi('MatchParen',     s:yellow_brace,  s:bg_brace,     'bold',      s:none)
call s:hi('QuickFixLine',   s:none,          s:bg_selection, '',          s:none)

call s:hi('NonText',        s:fg_guide_active, s:none,       '',          s:none)
call s:hi('Whitespace',     s:fg_guide_active, s:none,       '',          s:none)
call s:hi('SpecialKey',     s:fg_guide_active, s:none,       '',          s:none)
call s:hi('EndOfBuffer',    s:fg_guide,      s:none,         '',          s:none)
call s:hi('Conceal',        s:fg_doc,        s:none,         '',          s:none)

call s:hi('Directory',      s:cyan,          s:none,         '',          s:none)
call s:hi('Title',          s:orange_coral,  s:none,         'bold',      s:none)
call s:hi('Question',       s:green,         s:none,         '',          s:none)
call s:hi('MoreMsg',        s:green,         s:none,         '',          s:none)
call s:hi('ModeMsg',        s:fg_var,        s:none,         'bold',      s:none)
call s:hi('ErrorMsg',       s:red,           s:none,         'bold',      s:none)
call s:hi('WarningMsg',     s:amber,         s:none,         '',          s:none)

" ---------------------------------------------------------------------------
" Spelling & Diff
" ---------------------------------------------------------------------------
call s:hi('SpellBad',       s:none,          s:none,         'undercurl', s:red_error)
call s:hi('SpellCap',       s:none,          s:none,         'undercurl', s:typo)
call s:hi('SpellLocal',     s:none,          s:none,         'undercurl', s:info)
call s:hi('SpellRare',      s:none,          s:none,         'undercurl', s:purple)

call s:hi('DiffAdd',        s:none,          s:bg_diff_add,    '',        s:none)
call s:hi('DiffChange',     s:none,          s:bg_diff_change, '',        s:none)
call s:hi('DiffText',       s:none,          s:bg_diff_text,   'bold',    s:none)
call s:hi('DiffDelete',     s:vcs_deleted,   s:bg_diff_delete, '',        s:none)

call s:hi('diffAdded',      s:vcs_added,     s:none,         '',          s:none)
call s:hi('diffRemoved',    s:vcs_deleted,   s:none,         '',          s:none)
call s:hi('diffChanged',    s:vcs_modified,  s:none,         '',          s:none)
call s:hi('diffFile',       s:cyan,          s:none,         'bold',      s:none)
call s:hi('diffNewFile',    s:vcs_added,     s:none,         '',          s:none)
call s:hi('diffOldFile',    s:vcs_deleted,   s:none,         '',          s:none)
call s:hi('diffLine',       s:purple,        s:none,         '',          s:none)

" ---------------------------------------------------------------------------
" Standard Vim Syntax Groups
" ---------------------------------------------------------------------------
call s:hi('Comment',        s:fg_comment,    s:none,         'italic',    s:none)
call s:hi('SpecialComment', s:fg_doc,        s:none,         'bold,italic', s:none)
call s:hi('Todo',           s:orange_todo,   s:none,         'italic',    s:none)

call s:hi('Constant',       s:purple,        s:none,         '',          s:none)
call s:hi('String',         s:yellow,        s:none,         '',          s:none)
call s:hi('Character',      s:yellow,        s:none,         '',          s:none)
call s:hi('Number',         s:purple,        s:none,         '',          s:none)
call s:hi('Boolean',        s:purple,        s:none,         '',          s:none)
call s:hi('Float',          s:purple,        s:none,         '',          s:none)

call s:hi('Identifier',     s:fg_var,        s:none,         '',          s:none)
call s:hi('Function',       s:green,         s:none,         '',          s:none)

call s:hi('Statement',      s:pink,          s:none,         '',          s:none)
call s:hi('Conditional',    s:pink,          s:none,         '',          s:none)
call s:hi('Repeat',         s:pink,          s:none,         '',          s:none)
call s:hi('Label',          s:amber,         s:none,         '',          s:none)
call s:hi('Operator',       s:fg_punct,      s:none,         '',          s:none)
call s:hi('Keyword',        s:pink,          s:none,         '',          s:none)
call s:hi('Exception',      s:pink,          s:none,         '',          s:none)

call s:hi('PreProc',        s:orange_dark,   s:none,         '',          s:none)
call s:hi('Include',        s:pink,          s:none,         '',          s:none)
call s:hi('Define',         s:orange_dark,   s:none,         '',          s:none)
call s:hi('Macro',          s:pink,          s:none,         '',          s:none)
call s:hi('PreCondit',      s:orange_dark,   s:none,         '',          s:none)

call s:hi('Type',           s:cyan,          s:none,         '',          s:none)
call s:hi('StorageClass',   s:pink,          s:none,         '',          s:none)
call s:hi('Structure',      s:pink,          s:none,         '',          s:none)
call s:hi('Typedef',        s:blue,          s:none,         '',          s:none)

call s:hi('Special',        s:purple,        s:none,         '',          s:none)
call s:hi('SpecialChar',    s:purple,        s:none,         '',          s:none)
call s:hi('Tag',            s:pink,          s:none,         '',          s:none)
call s:hi('Delimiter',      s:fg_punct,      s:none,         '',          s:none)
call s:hi('Debug',          s:orange,        s:none,         '',          s:none)

call s:hi('Underlined',     s:blue_link,     s:none,         'underline', s:none)
call s:hi('Ignore',         s:fg_unused,     s:none,         '',          s:none)
call s:hi('Error',          s:red,           s:none,         'bold',      s:none)

" ---------------------------------------------------------------------------
" Classic Vim Language Overrides (HTML, CSS, Vue, Rust, Markdown)
" ---------------------------------------------------------------------------
call s:hi('htmlTag',             s:fg_tag_punct, s:none, '',            s:none)
call s:hi('htmlEndTag',          s:fg_tag_punct, s:none, '',            s:none)
call s:hi('htmlTagName',         s:pink,         s:none, '',            s:none)
call s:hi('htmlSpecialTagName',  s:pink,         s:none, '',            s:none)
call s:hi('htmlArg',             s:cyan,         s:none, '',            s:none)

call s:hi('cssProp',             s:fg_prop,      s:none, '',            s:none)
call s:hi('cssAttr',             s:cyan,         s:none, '',            s:none)
call s:hi('cssClassName',        s:green_light,  s:none, '',            s:none)
call s:hi('cssClassNameDot',     s:green_light,  s:none, '',            s:none)
call s:hi('cssIdentifier',       s:orange,       s:none, '',            s:none)
call s:hi('cssPseudoClassId',    s:green_pseudo, s:none, '',            s:none)
call s:hi('cssFunctionName',     s:green,        s:none, '',            s:none)
call s:hi('cssColor',            s:purple,       s:none, '',            s:none)
call s:hi('cssImportant',        s:pink,         s:none, '',            s:none)

call s:hi('rustAttribute',       s:orange,       s:none, 'bold,italic', s:none)
call s:hi('rustDerive',          s:orange,       s:none, 'bold,italic', s:none)
call s:hi('rustDeriveTrait',     s:cyan,         s:none, '',            s:none)
call s:hi('rustLifetime',        s:amber,        s:none, 'italic',      s:none)
call s:hi('rustMacro',           s:pink,         s:none, '',            s:none)
call s:hi('rustSelf',            s:fg_self,      s:none, 'italic',      s:none)
call s:hi('rustType',            s:cyan,         s:none, 'italic',      s:none)
call s:hi('rustModPath',         s:fg_ident,     s:none, '',            s:none)

call s:hi('markdownHeadingDelimiter', s:orange_coral, s:none, 'bold',   s:none)
call s:hi('markdownH1',          s:orange_coral, s:none, 'bold',        s:none)
call s:hi('markdownH2',          s:orange_coral, s:none, 'bold',        s:none)
call s:hi('markdownH3',          s:orange_coral, s:none, 'bold',        s:none)
call s:hi('markdownH4',          s:orange_coral, s:none, 'bold',        s:none)
call s:hi('markdownH5',          s:orange_coral, s:none, 'bold',        s:none)
call s:hi('markdownH6',          s:orange_coral, s:none, 'bold',        s:none)
call s:hi('markdownCode',        s:blue_bright,  s:none, '',            s:none)
call s:hi('markdownCodeBlock',   s:fg_var,       s:none, '',            s:none)
call s:hi('markdownUrl',         s:blue_link,    s:none, 'underline',   s:none)
call s:hi('markdownLinkText',    s:cyan,         s:none, '',            s:none)

" ---------------------------------------------------------------------------
" Neovim: Treesitter, LSP Semantic Tokens, Diagnostics & Plugins
" ---------------------------------------------------------------------------
if has('nvim')
  " Comments
  call s:hi('@comment',                s:fg_comment,   s:none, 'italic',      s:none)
  call s:hi('@comment.documentation',  s:fg_comment,   s:none, 'italic',      s:none)
  call s:hi('@comment.todo',           s:orange_todo,  s:none, 'italic',      s:none)
  call s:hi('@comment.note',           s:cyan,         s:none, 'italic',      s:none)
  call s:hi('@comment.warning',        s:amber,        s:none, 'italic',      s:none)
  call s:hi('@comment.error',          s:red,          s:none, 'bold,italic', s:none)

  " Keywords & Operators
  call s:hi('@keyword',                s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.function',       s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.return',         s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.conditional',    s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.repeat',         s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.exception',      s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.import',         s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.modifier',       s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.type',           s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.operator',       s:pink,         s:none, '',            s:none)
  call s:hi('@keyword.directive',      s:orange_dark,  s:none, '',            s:none)
  call s:hi('@keyword.directive.define', s:orange_dark, s:none, '',           s:none)
  call s:hi('@operator',               s:fg_punct,     s:none, '',            s:none)

  " Punctuation
  call s:hi('@punctuation.bracket',    s:fg_punct,     s:none, '',            s:none)
  call s:hi('@punctuation.delimiter',  s:fg_punct,     s:none, '',            s:none)
  call s:hi('@punctuation.special',    s:orange_bright, s:none, '',           s:none)

  " Literals & Strings
  call s:hi('@string',                 s:yellow,       s:none, '',            s:none)
  call s:hi('@string.escape',          s:purple,       s:none, '',            s:none)
  call s:hi('@string.regexp',          s:blue_muted,   s:none, '',            s:none)
  call s:hi('@string.special',         s:purple,       s:none, '',            s:none)
  call s:hi('@string.special.url',     s:blue_link,    s:none, 'underline',   s:none)
  call s:hi('@character',              s:yellow,       s:none, '',            s:none)
  call s:hi('@character.special',      s:purple,       s:none, '',            s:none)
  call s:hi('@number',                 s:purple,       s:none, '',            s:none)
  call s:hi('@number.float',           s:purple,       s:none, '',            s:none)
  call s:hi('@boolean',                s:purple,       s:none, '',            s:none)
  call s:hi('@constant',               s:purple,       s:none, '',            s:none)
  call s:hi('@constant.builtin',       s:purple,       s:none, '',            s:none)
  call s:hi('@constant.macro',         s:green_muted,  s:none, '',            s:none)

  " Variables, Parameters & Fields
  call s:hi('@variable',               s:fg_var,       s:none, '',            s:none)
  call s:hi('@variable.builtin',       s:fg_self,      s:none, 'italic',      s:none)
  call s:hi('@variable.parameter',     s:fg_param,     s:none, '',            s:none)
  call s:hi('@variable.member',        s:fg_var,       s:none, '',            s:none)
  call s:hi('@property',               s:fg_var,       s:none, '',            s:none)
  call s:hi('@module',                 s:fg_ident,     s:none, '',            s:none)
  call s:hi('@label',                  s:amber,        s:none, '',            s:none)

  " Functions & Types
  call s:hi('@function',               s:green,        s:none, '',            s:none)
  call s:hi('@function.builtin',       s:green,        s:none, '',            s:none)
  call s:hi('@function.call',          s:green,        s:none, '',            s:none)
  call s:hi('@function.method',        s:green,        s:none, '',            s:none)
  call s:hi('@function.method.call',   s:green,        s:none, '',            s:none)
  call s:hi('@function.macro',         s:pink,         s:none, '',            s:none)
  call s:hi('@constructor',            s:cyan,         s:none, '',            s:none)

  call s:hi('@type',                   s:cyan,         s:none, '',            s:none)
  call s:hi('@type.builtin',           s:cyan,         s:none, 'italic',      s:none)
  call s:hi('@type.definition',        s:cyan,         s:none, '',            s:none)
  call s:hi('@attribute',              s:orange,       s:none, 'bold,italic', s:none)
  call s:hi('@attribute.builtin',      s:orange,       s:none, 'bold,italic', s:none)

  " Tags, Vue, CSS & Markup
  call s:hi('@tag',                    s:pink,         s:none, '',            s:none)
  call s:hi('@tag.builtin',            s:pink,         s:none, '',            s:none)
  call s:hi('@tag.attribute',          s:cyan,         s:none, '',            s:none)
  call s:hi('@tag.delimiter',          s:fg_tag_punct, s:none, '',            s:none)

  call s:hi('@property.css',           s:fg_prop,      s:none, '',            s:none)
  call s:hi('@property.scss',          s:fg_prop,      s:none, '',            s:none)
  call s:hi('@type.css',               s:pink,         s:none, '',            s:none)

  call s:hi('@attribute.rust',         s:orange,       s:none, 'bold,italic', s:none)
  call s:hi('@function.macro.rust',    s:pink,         s:none, '',            s:none)
  call s:hi('@label.rust',             s:amber,        s:none, 'italic',      s:none)
  call s:hi('@constant.rust',          s:fg_ident,     s:none, '',            s:none)

  call s:hi('@markup.heading',         s:orange_coral, s:none, 'bold',        s:none)
  call s:hi('@markup.heading.1',       s:orange_coral, s:none, 'bold',        s:none)
  call s:hi('@markup.heading.2',       s:orange_coral, s:none, 'bold',        s:none)
  call s:hi('@markup.heading.3',       s:orange_coral, s:none, 'bold',        s:none)
  call s:hi('@markup.heading.4',       s:orange_coral, s:none, 'bold',        s:none)
  call s:hi('@markup.heading.5',       s:orange_coral, s:none, 'bold',        s:none)
  call s:hi('@markup.heading.6',       s:orange_coral, s:none, 'bold',        s:none)
  call s:hi('@markup.raw',             s:blue_bright,  s:none, '',            s:none)
  call s:hi('@markup.raw.block',       s:fg_var,       s:none, '',            s:none)
  call s:hi('@markup.strong',          s:fg_var,       s:none, 'bold',        s:none)
  call s:hi('@markup.italic',          s:fg_var,       s:none, 'italic',      s:none)
  call s:hi('@markup.strikethrough',   s:fg_comment,   s:none, 'strikethrough', s:none)
  call s:hi('@markup.link',            s:cyan,         s:none, '',            s:none)
  call s:hi('@markup.link.label',      s:cyan,         s:none, '',            s:none)
  call s:hi('@markup.link.url',        s:blue_link,    s:none, 'underline',   s:none)
  call s:hi('@markup.list',            s:pink,         s:none, '',            s:none)
  call s:hi('@markup.quote',           s:fg_comment,   s:none, 'italic',      s:none)

  call s:hi('@diff.plus',              s:vcs_added,    s:none, '',            s:none)
  call s:hi('@diff.minus',             s:vcs_deleted,  s:none, '',            s:none)
  call s:hi('@diff.delta',             s:vcs_modified, s:none, '',            s:none)

  " LSP Semantic Tokens
  call s:hi('@lsp.type.class',         s:cyan,         s:none, '',            s:none)
  call s:hi('@lsp.type.struct',        s:cyan,         s:none, '',            s:none)
  call s:hi('@lsp.type.enum',          s:cyan,         s:none, '',            s:none)
  call s:hi('@lsp.type.interface',     s:cyan,         s:none, '',            s:none)
  call s:hi('@lsp.type.type',          s:cyan,         s:none, '',            s:none)
  call s:hi('@lsp.type.typeParameter', s:cyan,         s:none, '',            s:none)
  call s:hi('@lsp.type.enumMember',    s:purple,       s:none, '',            s:none)
  call s:hi('@lsp.type.function',      s:green,        s:none, '',            s:none)
  call s:hi('@lsp.type.method',        s:green,        s:none, '',            s:none)
  call s:hi('@lsp.type.macro',         s:pink,         s:none, '',            s:none)
  call s:hi('@lsp.type.decorator',     s:orange,       s:none, 'bold,italic', s:none)
  call s:hi('@lsp.type.namespace',     s:fg_ident,     s:none, '',            s:none)
  call s:hi('@lsp.type.parameter',     s:fg_param,     s:none, '',            s:none)
  call s:hi('@lsp.type.property',      s:fg_var,       s:none, '',            s:none)
  call s:hi('@lsp.type.variable',      s:fg_var,       s:none, '',            s:none)
  call s:hi('@lsp.type.lifetime',      s:amber,        s:none, 'italic',      s:none)
  call s:hi('@lsp.mod.deprecated',     s:none,         s:none, 'strikethrough', s:none)
  call s:hi('@lsp.typemod.variable.global', s:orange,  s:none, '',            s:none)
  call s:hi('@lsp.typemod.variable.defaultLibrary', s:purple, s:none, '',     s:none)

  " LSP References & Inlay Hints
  call s:hi('LspReferenceText',        s:none,         s:bg_caret_ident, '',  s:none)
  call s:hi('LspReferenceRead',        s:none,         s:bg_caret_ident, '',  s:none)
  call s:hi('LspReferenceWrite',       s:none,         s:bg_caret_write, '',  s:none)
  call s:hi('LspInlayHint',            s:fg_comment,   s:bg_inlay, 'italic',  s:none)

  " Diagnostics
  call s:hi('DiagnosticError',         s:red_error,    s:none, '',            s:none)
  call s:hi('DiagnosticWarn',          s:warn_stripe,  s:none, '',            s:none)
  call s:hi('DiagnosticInfo',          s:info,         s:none, '',            s:none)
  call s:hi('DiagnosticHint',          s:typo,         s:none, '',            s:none)
  call s:hi('DiagnosticOk',            s:green,        s:none, '',            s:none)

  call s:hi('DiagnosticVirtualTextError', s:red_error,   s:bg_error, 'italic', s:none)
  call s:hi('DiagnosticVirtualTextWarn',  s:warn_stripe, s:bg_warn,  'italic', s:none)
  call s:hi('DiagnosticVirtualTextInfo',  s:info,        s:bg_inlay, 'italic', s:none)
  call s:hi('DiagnosticVirtualTextHint',  s:typo,        s:bg_inlay, 'italic', s:none)

  call s:hi('DiagnosticUnderlineError', s:none,        s:none, 'undercurl',   s:red_error)
  call s:hi('DiagnosticUnderlineWarn',  s:none,        s:none, 'undercurl',   s:warn_stripe)
  call s:hi('DiagnosticUnderlineInfo',  s:none,        s:none, 'undercurl',   s:info)
  call s:hi('DiagnosticUnderlineHint',  s:none,        s:none, 'undercurl',   s:typo)
  call s:hi('DiagnosticUnnecessary',    s:fg_unused,   s:none, '',            s:none)
  call s:hi('DiagnosticDeprecated',     s:fg,          s:none, 'strikethrough', s:none)

  " GitSigns & Telescope
  call s:hi('GitSignsAdd',             s:vcs_added,    s:bg_gutter, '',       s:none)
  call s:hi('GitSignsChange',          s:vcs_modified, s:bg_gutter, '',       s:none)
  call s:hi('GitSignsDelete',          s:vcs_deleted,  s:bg_gutter, '',       s:none)

  call s:hi('TelescopeNormal',         s:fg_var,       s:bg_float,     '',    s:none)
  call s:hi('TelescopeBorder',         s:fg_border,    s:bg_float,     '',    s:none)
  call s:hi('TelescopePromptTitle',    s:pink,         s:bg_float,     'bold', s:none)
  call s:hi('TelescopeResultsTitle',   s:cyan,         s:bg_float,     'bold', s:none)
  call s:hi('TelescopePreviewTitle',   s:green,        s:bg_float,     'bold', s:none)
  call s:hi('TelescopeSelection',      s:fg_prop,      s:bg_selection, 'bold', s:none)
  call s:hi('TelescopeMatching',       s:cyan,         s:none,         'bold', s:none)

  " Neovim Terminal ANSI Colors
  let g:terminal_color_0  = '#2E3436'
  let g:terminal_color_1  = '#CC0000'
  let g:terminal_color_2  = '#4E9A06'
  let g:terminal_color_3  = '#C4A000'
  let g:terminal_color_4  = '#3465A4'
  let g:terminal_color_5  = '#75507B'
  let g:terminal_color_6  = '#06989A'
  let g:terminal_color_7  = '#D3D7CF'
  let g:terminal_color_8  = '#555753'
  let g:terminal_color_9  = '#EF2929'
  let g:terminal_color_10 = '#8AE234'
  let g:terminal_color_11 = '#FCE94F'
  let g:terminal_color_12 = '#729FCF'
  let g:terminal_color_13 = '#AD7FA8'
  let g:terminal_color_14 = '#34E2E2'
  let g:terminal_color_15 = '#F0F0F0'
else
  " Vim 8+ Terminal ANSI Colors
  let g:terminal_ansi_colors = [
        \ '#2E3436', '#CC0000', '#4E9A06', '#C4A000',
        \ '#3465A4', '#75507B', '#06989A', '#D3D7CF',
        \ '#555753', '#EF2929', '#8AE234', '#FCE94F',
        \ '#729FCF', '#AD7FA8', '#34E2E2', '#F0F0F0',
        \ ]
endif
