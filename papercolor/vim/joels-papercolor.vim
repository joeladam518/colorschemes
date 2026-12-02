" Name:        Joel's PaperColor
" Description: Custom dark PaperColor/Monokai hybrid colorscheme for Vim and Neovim
" Author:      Joel Haker

set background=dark

hi clear
if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'joels-papercolor'

" Palette: [gui_hex, cterm_256]
let s:none             = ['NONE',    'NONE']

let s:bg               = ['#202020', 234]
let s:bg_gutter        = ['#1D1D1D', 234]
let s:bg_line          = ['#252525', 235]
let s:bg_chrome        = ['#181818', 233]
let s:bg_pmenu         = ['#282828', 235]
let s:bg_float         = ['#1D1D1D', 234]
let s:bg_selection     = ['#504569', 60]
let s:bg_search        = ['#155221', 22]
let s:bg_incsearch     = ['#32593D', 23]
let s:bg_caret_ident   = ['#344134', 237]
let s:bg_caret_write   = ['#40332B', 237]
let s:bg_brace         = ['#3B514D', 238]
let s:bg_folded        = ['#3A3A3A', 237]
let s:bg_inlay         = ['#2F2F2F', 236]
let s:bg_warn          = ['#45413A', 238]
let s:bg_error         = ['#4B1515', 52]
let s:bg_diff_add      = ['#294436', 22]
let s:bg_diff_change   = ['#12404B', 23]
let s:bg_diff_text     = ['#1D5665', 24]
let s:bg_diff_delete   = ['#41454B', 238]

let s:fg               = ['#DDDDDD', 253]
let s:fg_ident         = ['#E0E0E0', 254]
let s:fg_field         = ['#F0F0F0', 255]
let s:fg_prop          = ['#EEEEEE', 255]
let s:fg_template      = ['#C6C6C6', 251]
let s:fg_self          = ['#A5AAAF', 248]
let s:fg_punct         = ['#999999', 246]
let s:fg_brace         = ['#808080', 244]
let s:fg_comment       = ['#777470', 243]
let s:fg_doc           = ['#888888', 245]
let s:fg_shebang       = ['#959595', 246]
let s:fg_unused        = ['#727072', 243]
let s:fg_deprecated    = ['#C3C3C3', 251]
let s:fg_lineno        = ['#606366', 241]
let s:fg_lineno_cur    = ['#A4A3A3', 248]
let s:fg_guide         = ['#373737', 237]
let s:fg_guide_active  = ['#505050', 239]
let s:fg_border        = ['#43474A', 238]

let s:purple           = ['#AF87D7', 140]
let s:purple_muted     = ['#9876AA', 139]
let s:purple_violet    = ['#948AE3', 141]
let s:purple_bright    = ['#AE81FF', 141]
let s:pink             = ['#FC618D', 204]
let s:pink_magenta     = ['#FF5FAF', 205]
let s:green            = ['#7BD88F', 114]
let s:green_lime       = ['#AFD700', 148]
let s:green_bright     = ['#A7E22E', 148]
let s:green_muted      = ['#5FAF5F', 71]
let s:orange           = ['#F59762', 209]
let s:orange_coral     = ['#FD9353', 209]
let s:orange_peach     = ['#F0B070', 215]
let s:orange_amber     = ['#FFAF00', 214]
let s:orange_tangerine = ['#FE9720', 208]
let s:orange_todo      = ['#FF8700', 208]
let s:yellow           = ['#D2BE5F', 179]
let s:yellow_bright    = ['#E6DA74', 186]
let s:cyan             = ['#00AFAF', 37]
let s:cyan_bright      = ['#78DCE8', 117]
let s:cyan_link        = ['#82E9F5', 117]
let s:blue             = ['#50AFFF', 75]
let s:blue_muted       = ['#6897BB', 67]
let s:blue_followed    = ['#287BDE', 32]
let s:red              = ['#DC322C', 160]
let s:red_error        = ['#BC3F3C', 131]
let s:red_crimson      = ['#D1243B', 161]
let s:warn_stripe      = ['#BE9117', 136]
let s:info             = ['#AEAE80', 144]
let s:typo             = ['#659C6B', 71]

let s:vcs_added        = ['#C3E88D', 150]
let s:vcs_modified     = ['#80CBC4', 116]
let s:vcs_deleted      = ['#808080', 244]
let s:vcs_deleted_diff = ['#F77669', 210]
let s:vcs_merged       = ['#C792EA', 176]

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
call s:hi('NormalFloat',    s:fg_ident,      s:bg_float,     '',          s:none)
call s:hi('FloatBorder',    s:fg_border,     s:bg_float,     '',          s:none)
call s:hi('FloatTitle',     s:orange_coral,  s:bg_float,     'bold',      s:none)

call s:hi('Cursor',         s:bg,            s:fg_field,     '',          s:none)
call s:hi('lCursor',        s:bg,            s:fg_field,     '',          s:none)
call s:hi('CursorIM',       s:bg,            s:fg_field,     '',          s:none)
call s:hi('CursorLine',     s:none,          s:bg_line,      '',          s:none)
call s:hi('CursorColumn',   s:none,          s:bg_line,      '',          s:none)
call s:hi('ColorColumn',    s:none,          s:bg_gutter,    '',          s:none)

call s:hi('LineNr',         s:fg_lineno,     s:bg_gutter,    '',          s:none)
call s:hi('CursorLineNr',   s:fg_lineno_cur, s:bg_line,      'bold',      s:none)
call s:hi('SignColumn',     s:fg_lineno,     s:bg_gutter,    '',          s:none)
call s:hi('FoldColumn',     s:fg_brace,      s:bg_gutter,    '',          s:none)
call s:hi('Folded',         s:fg_brace,      s:bg_folded,    'italic',    s:none)

call s:hi('VertSplit',      s:fg_guide,      s:bg,           '',          s:none)
call s:hi('WinSeparator',   s:fg_guide,      s:bg,           '',          s:none)
call s:hi('StatusLine',     s:fg_field,      s:bg_chrome,    '',          s:none)
call s:hi('StatusLineNC',   s:fg_comment,    s:bg_chrome,    '',          s:none)
call s:hi('TabLine',        s:fg_punct,      s:bg_chrome,    '',          s:none)
call s:hi('TabLineFill',    s:fg_punct,      s:bg_chrome,    '',          s:none)
call s:hi('TabLineSel',     s:fg_field,      s:bg,           'bold',      s:none)
call s:hi('WinBar',         s:fg_field,      s:bg_gutter,    'bold',      s:none)
call s:hi('WinBarNC',       s:fg_comment,    s:bg_gutter,    '',          s:none)

call s:hi('Pmenu',          s:fg_ident,      s:bg_pmenu,     '',          s:none)
call s:hi('PmenuSel',       s:fg_field,      s:bg_selection, 'bold',      s:none)
call s:hi('PmenuSbar',      s:none,          s:bg_gutter,    '',          s:none)
call s:hi('PmenuThumb',     s:none,          s:fg_comment,   '',          s:none)
call s:hi('WildMenu',       s:fg_field,      s:bg_selection, 'bold',      s:none)

call s:hi('Visual',         s:none,          s:bg_selection, '',          s:none)
call s:hi('VisualNOS',      s:none,          s:bg_selection, '',          s:none)
call s:hi('Search',         s:fg_field,      s:bg_search,    '',          s:none)
call s:hi('IncSearch',      s:fg_field,      s:bg_incsearch, 'bold',      s:none)
call s:hi('CurSearch',      s:fg_field,      s:bg_incsearch, 'bold',      s:none)
call s:hi('Substitute',     s:fg_field,      s:bg_selection, 'bold',      s:none)
call s:hi('MatchParen',     s:orange_amber,  s:bg_brace,     'bold',      s:none)
call s:hi('QuickFixLine',   s:none,          s:bg_selection, '',          s:none)

call s:hi('NonText',        s:fg_guide_active, s:none,       '',          s:none)
call s:hi('Whitespace',     s:fg_guide_active, s:none,       '',          s:none)
call s:hi('SpecialKey',     s:fg_guide_active, s:none,       '',          s:none)
call s:hi('EndOfBuffer',    s:fg_guide,      s:none,         '',          s:none)
call s:hi('Conceal',        s:fg_brace,      s:none,         '',          s:none)

call s:hi('Directory',      s:cyan_bright,   s:none,         '',          s:none)
call s:hi('Title',          s:orange_coral,  s:none,         'bold',      s:none)
call s:hi('Question',       s:green,         s:none,         '',          s:none)
call s:hi('MoreMsg',        s:green,         s:none,         '',          s:none)
call s:hi('ModeMsg',        s:fg_field,      s:none,         'bold',      s:none)
call s:hi('ErrorMsg',       s:red,           s:none,         'bold',      s:none)
call s:hi('WarningMsg',     s:orange_amber,  s:none,         '',          s:none)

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
call s:hi('DiffDelete',     s:vcs_deleted_diff, s:bg_diff_delete, '',     s:none)

call s:hi('diffAdded',      s:vcs_added,     s:none,         '',          s:none)
call s:hi('diffRemoved',    s:vcs_deleted_diff, s:none,      '',          s:none)
call s:hi('diffChanged',    s:vcs_modified,  s:none,         '',          s:none)
call s:hi('diffFile',       s:cyan_bright,   s:none,         'bold',      s:none)
call s:hi('diffNewFile',    s:vcs_added,     s:none,         '',          s:none)
call s:hi('diffOldFile',    s:vcs_deleted_diff, s:none,      '',          s:none)
call s:hi('diffLine',       s:purple,        s:none,         '',          s:none)

" ---------------------------------------------------------------------------
" Standard Vim Syntax Groups
" ---------------------------------------------------------------------------
call s:hi('Comment',        s:fg_comment,    s:none,         'italic',    s:none)
call s:hi('SpecialComment', s:fg_doc,        s:none,         'bold,italic', s:none)
call s:hi('Todo',           s:orange_todo,   s:none,         'italic',    s:none)

call s:hi('Constant',       s:pink,          s:none,         '',          s:none)
call s:hi('String',         s:yellow,        s:none,         '',          s:none)
call s:hi('Character',      s:yellow,        s:none,         '',          s:none)
call s:hi('Number',         s:pink,          s:none,         '',          s:none)
call s:hi('Boolean',        s:pink,          s:none,         '',          s:none)
call s:hi('Float',          s:pink,          s:none,         '',          s:none)

call s:hi('Identifier',     s:fg_ident,      s:none,         '',          s:none)
call s:hi('Function',       s:green,         s:none,         '',          s:none)

call s:hi('Statement',      s:purple,        s:none,         '',          s:none)
call s:hi('Conditional',    s:purple,        s:none,         '',          s:none)
call s:hi('Repeat',         s:purple,        s:none,         '',          s:none)
call s:hi('Label',          s:orange_amber,  s:none,         '',          s:none)
call s:hi('Operator',       s:cyan,          s:none,         '',          s:none)
call s:hi('Keyword',        s:purple,        s:none,         '',          s:none)
call s:hi('Exception',      s:purple,        s:none,         '',          s:none)

call s:hi('PreProc',        s:blue,          s:none,         '',          s:none)
call s:hi('Include',        s:purple,        s:none,         '',          s:none)
call s:hi('Define',         s:blue,          s:none,         '',          s:none)
call s:hi('Macro',          s:pink,          s:none,         '',          s:none)
call s:hi('PreCondit',      s:blue,          s:none,         '',          s:none)

call s:hi('Type',           s:orange,        s:none,         '',          s:none)
call s:hi('StorageClass',   s:purple,        s:none,         '',          s:none)
call s:hi('Structure',      s:purple,        s:none,         '',          s:none)
call s:hi('Typedef',        s:orange,        s:none,         '',          s:none)

call s:hi('Special',        s:pink,          s:none,         '',          s:none)
call s:hi('SpecialChar',    s:pink,          s:none,         '',          s:none)
call s:hi('Tag',            s:pink,          s:none,         '',          s:none)
call s:hi('Delimiter',      s:fg_punct,      s:none,         '',          s:none)
call s:hi('Debug',          s:blue,          s:none,         '',          s:none)

call s:hi('Underlined',     s:cyan_link,     s:none,         'underline', s:none)
call s:hi('Ignore',         s:fg_unused,     s:none,         '',          s:none)
call s:hi('Error',          s:red,           s:none,         'bold',      s:none)

" ---------------------------------------------------------------------------
" Classic Vim Language Overrides (HTML, CSS, Rust, Markdown)
" ---------------------------------------------------------------------------
call s:hi('htmlTag',             s:fg_punct,     s:none, '',            s:none)
call s:hi('htmlEndTag',          s:fg_punct,     s:none, '',            s:none)
call s:hi('htmlTagName',         s:pink,         s:none, '',            s:none)
call s:hi('htmlSpecialTagName',  s:pink,         s:none, '',            s:none)
call s:hi('htmlArg',             s:orange_amber, s:none, '',            s:none)
call s:hi('htmlString',          s:green_lime,   s:none, '',            s:none)

call s:hi('cssProp',             s:fg_prop,      s:none, '',            s:none)
call s:hi('cssAttr',             s:cyan,         s:none, '',            s:none)
call s:hi('cssTagName',          s:purple,       s:none, '',            s:none)
call s:hi('cssClassName',        s:orange_amber, s:none, '',            s:none)
call s:hi('cssClassNameDot',     s:orange_amber, s:none, '',            s:none)
call s:hi('cssIdentifier',       s:blue,         s:none, '',            s:none)
call s:hi('cssPseudoClassId',    s:yellow,       s:none, 'italic',      s:none)
call s:hi('cssFunctionName',     s:green,        s:none, '',            s:none)
call s:hi('cssColor',            s:purple_violet, s:none, '',           s:none)
call s:hi('cssImportant',        s:pink_magenta, s:none, '',            s:none)

call s:hi('rustAttribute',       s:blue,         s:none, 'bold,italic', s:none)
call s:hi('rustDerive',          s:blue,         s:none, 'bold,italic', s:none)
call s:hi('rustDeriveTrait',     s:orange,       s:none, '',            s:none)
call s:hi('rustLifetime',        s:orange_amber, s:none, 'italic',      s:none)
call s:hi('rustMacro',           s:pink,         s:none, '',            s:none)
call s:hi('rustSelf',            s:fg_self,      s:none, 'italic',      s:none)
call s:hi('rustType',            s:orange,       s:none, 'italic',      s:none)
call s:hi('rustModPath',         s:fg_ident,     s:none, '',            s:none)

call s:hi('markdownHeadingDelimiter', s:orange_coral, s:none, 'bold',   s:none)
call s:hi('markdownH1',          s:orange_coral,  s:none, 'bold',       s:none)
call s:hi('markdownH2',          s:orange_coral,  s:none, 'bold',       s:none)
call s:hi('markdownH3',          s:orange_coral,  s:none, 'bold',       s:none)
call s:hi('markdownH4',          s:orange_coral,  s:none, 'bold',       s:none)
call s:hi('markdownH5',          s:orange_coral,  s:none, 'bold',       s:none)
call s:hi('markdownH6',          s:orange_coral,  s:none, 'bold',       s:none)
call s:hi('markdownCode',        s:purple_bright, s:none, '',           s:none)
call s:hi('markdownCodeBlock',   s:fg_ident,      s:none, '',           s:none)
call s:hi('markdownUrl',         s:cyan_link,     s:none, 'underline',  s:none)
call s:hi('markdownLinkText',    s:orange,        s:none, '',           s:none)

" ---------------------------------------------------------------------------
" Neovim: Treesitter, LSP Semantic Tokens, Diagnostics & Plugins
" ---------------------------------------------------------------------------
if has('nvim')
  " Comments
  call s:hi('@comment',                s:fg_comment,    s:none, 'italic',      s:none)
  call s:hi('@comment.documentation',  s:fg_comment,    s:none, 'italic',      s:none)
  call s:hi('@comment.todo',           s:orange_todo,   s:none, 'italic',      s:none)
  call s:hi('@comment.note',           s:cyan_bright,   s:none, 'italic',      s:none)
  call s:hi('@comment.warning',        s:orange_amber,  s:none, 'italic',      s:none)
  call s:hi('@comment.error',          s:red,           s:none, 'bold,italic', s:none)

  " Keywords & Operators
  call s:hi('@keyword',                s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.function',       s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.return',         s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.conditional',    s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.repeat',         s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.exception',      s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.import',         s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.modifier',       s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.type',           s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.operator',       s:purple,        s:none, '',            s:none)
  call s:hi('@keyword.directive',      s:blue,          s:none, '',            s:none)
  call s:hi('@keyword.directive.define', s:blue,        s:none, '',            s:none)
  call s:hi('@operator',               s:cyan,          s:none, '',            s:none)

  " Punctuation
  call s:hi('@punctuation.bracket',    s:fg_brace,      s:none, '',            s:none)
  call s:hi('@punctuation.delimiter',  s:fg_punct,      s:none, '',            s:none)
  call s:hi('@punctuation.special',    s:orange,        s:none, '',            s:none)

  " Literals & Strings
  call s:hi('@string',                 s:yellow,        s:none, '',            s:none)
  call s:hi('@string.escape',          s:pink,          s:none, '',            s:none)
  call s:hi('@string.regexp',          s:blue_muted,    s:none, '',            s:none)
  call s:hi('@string.special',         s:pink,          s:none, '',            s:none)
  call s:hi('@string.special.url',     s:cyan_link,     s:none, 'underline',   s:none)
  call s:hi('@character',              s:yellow,        s:none, '',            s:none)
  call s:hi('@character.special',      s:pink,          s:none, '',            s:none)
  call s:hi('@number',                 s:pink,          s:none, '',            s:none)
  call s:hi('@number.float',           s:pink,          s:none, '',            s:none)
  call s:hi('@boolean',                s:pink,          s:none, '',            s:none)
  call s:hi('@constant',               s:pink,          s:none, '',            s:none)
  call s:hi('@constant.builtin',       s:pink,          s:none, '',            s:none)
  call s:hi('@constant.macro',         s:pink,          s:none, '',            s:none)

  " Variables, Parameters & Fields
  call s:hi('@variable',               s:fg_ident,      s:none, '',            s:none)
  call s:hi('@variable.builtin',       s:fg_self,       s:none, 'italic',      s:none)
  call s:hi('@variable.parameter',     s:fg_ident,      s:none, '',            s:none)
  call s:hi('@variable.member',        s:fg_field,      s:none, '',            s:none)
  call s:hi('@property',               s:fg_field,      s:none, '',            s:none)
  call s:hi('@module',                 s:fg_ident,      s:none, '',            s:none)
  call s:hi('@label',                  s:orange_amber,  s:none, '',            s:none)

  " Functions & Types
  call s:hi('@function',               s:green,         s:none, '',            s:none)
  call s:hi('@function.builtin',       s:green,         s:none, '',            s:none)
  call s:hi('@function.call',          s:green,         s:none, '',            s:none)
  call s:hi('@function.method',        s:green,         s:none, '',            s:none)
  call s:hi('@function.method.call',   s:green,         s:none, '',            s:none)
  call s:hi('@function.macro',         s:pink,          s:none, '',            s:none)
  call s:hi('@constructor',            s:orange,        s:none, '',            s:none)

  call s:hi('@type',                   s:orange,        s:none, '',            s:none)
  call s:hi('@type.builtin',           s:orange,        s:none, 'italic',      s:none)
  call s:hi('@type.definition',        s:orange,        s:none, '',            s:none)
  call s:hi('@attribute',              s:blue,          s:none, 'bold,italic', s:none)
  call s:hi('@attribute.builtin',      s:blue,          s:none, 'bold,italic', s:none)

  " Tags, Vue, CSS, Rust & Markup
  call s:hi('@tag',                    s:pink,          s:none, '',            s:none)
  call s:hi('@tag.builtin',            s:pink,          s:none, '',            s:none)
  call s:hi('@tag.attribute',          s:orange_amber,  s:none, '',            s:none)
  call s:hi('@tag.delimiter',          s:fg_punct,      s:none, '',            s:none)

  call s:hi('@string.html',            s:green_lime,    s:none, '',            s:none)
  call s:hi('@string.css',             s:green_lime,    s:none, '',            s:none)
  call s:hi('@property.css',           s:fg_prop,       s:none, '',            s:none)
  call s:hi('@property.scss',          s:fg_prop,       s:none, '',            s:none)
  call s:hi('@type.css',               s:purple,        s:none, '',            s:none)

  call s:hi('@attribute.rust',         s:blue,          s:none, 'bold,italic', s:none)
  call s:hi('@function.macro.rust',    s:pink,          s:none, '',            s:none)
  call s:hi('@label.rust',             s:orange_amber,  s:none, 'italic',      s:none)

  call s:hi('@markup.heading',         s:orange_coral,  s:none, 'bold',        s:none)
  call s:hi('@markup.heading.1',       s:orange_coral,  s:none, 'bold',        s:none)
  call s:hi('@markup.heading.2',       s:orange_coral,  s:none, 'bold',        s:none)
  call s:hi('@markup.heading.3',       s:orange_coral,  s:none, 'bold',        s:none)
  call s:hi('@markup.heading.4',       s:orange_coral,  s:none, 'bold',        s:none)
  call s:hi('@markup.heading.5',       s:orange_coral,  s:none, 'bold',        s:none)
  call s:hi('@markup.heading.6',       s:orange_coral,  s:none, 'bold',        s:none)
  call s:hi('@markup.raw',             s:purple_bright, s:none, '',            s:none)
  call s:hi('@markup.raw.block',       s:fg_ident,      s:none, '',            s:none)
  call s:hi('@markup.strong',          s:fg_field,      s:none, 'bold',        s:none)
  call s:hi('@markup.italic',          s:fg_field,      s:none, 'italic',      s:none)
  call s:hi('@markup.strikethrough',   s:fg_deprecated, s:none, 'strikethrough', s:none)
  call s:hi('@markup.link',            s:orange,        s:none, '',            s:none)
  call s:hi('@markup.link.label',      s:orange,        s:none, '',            s:none)
  call s:hi('@markup.link.url',        s:cyan_link,     s:none, 'underline',   s:none)
  call s:hi('@markup.list',            s:purple,        s:none, '',            s:none)
  call s:hi('@markup.quote',           s:fg_comment,    s:none, 'italic',      s:none)

  call s:hi('@diff.plus',              s:vcs_added,        s:none, '',         s:none)
  call s:hi('@diff.minus',             s:vcs_deleted_diff, s:none, '',         s:none)
  call s:hi('@diff.delta',             s:vcs_modified,     s:none, '',         s:none)

  " LSP Semantic Tokens
  call s:hi('@lsp.type.class',         s:orange,           s:none, '',         s:none)
  call s:hi('@lsp.type.struct',        s:orange,           s:none, '',         s:none)
  call s:hi('@lsp.type.enum',          s:orange,           s:none, '',         s:none)
  call s:hi('@lsp.type.interface',     s:orange,           s:none, '',         s:none)
  call s:hi('@lsp.type.type',          s:orange,           s:none, '',         s:none)
  call s:hi('@lsp.type.typeParameter', s:orange_tangerine, s:none, '',         s:none)
  call s:hi('@lsp.type.enumMember',    s:pink,             s:none, '',         s:none)
  call s:hi('@lsp.type.function',      s:green,            s:none, '',         s:none)
  call s:hi('@lsp.type.method',        s:green,            s:none, '',         s:none)
  call s:hi('@lsp.type.macro',         s:pink,             s:none, '',         s:none)
  call s:hi('@lsp.type.decorator',     s:blue,             s:none, 'bold,italic', s:none)
  call s:hi('@lsp.type.namespace',     s:fg_ident,         s:none, '',         s:none)
  call s:hi('@lsp.type.parameter',     s:fg_ident,         s:none, '',         s:none)
  call s:hi('@lsp.type.property',      s:fg_field,         s:none, '',         s:none)
  call s:hi('@lsp.type.variable',      s:fg_ident,         s:none, '',         s:none)
  call s:hi('@lsp.type.lifetime',      s:orange_amber,     s:none, 'italic',   s:none)
  call s:hi('@lsp.mod.deprecated',     s:none,             s:none, 'strikethrough', s:none)
  call s:hi('@lsp.typemod.variable.global', s:blue_muted,  s:none, 'bold',     s:none)
  call s:hi('@lsp.typemod.variable.defaultLibrary', s:pink, s:none, '',        s:none)

  " LSP References & Inlay Hints
  call s:hi('LspReferenceText',        s:none,          s:bg_caret_ident, '',  s:none)
  call s:hi('LspReferenceRead',        s:none,          s:bg_caret_ident, '',  s:none)
  call s:hi('LspReferenceWrite',       s:none,          s:bg_caret_write, '',  s:none)
  call s:hi('LspInlayHint',            s:fg_comment,    s:bg_inlay, 'italic',  s:none)

  " Diagnostics
  call s:hi('DiagnosticError',         s:red_error,     s:none, '',            s:none)
  call s:hi('DiagnosticWarn',          s:warn_stripe,   s:none, '',            s:none)
  call s:hi('DiagnosticInfo',          s:info,          s:none, '',            s:none)
  call s:hi('DiagnosticHint',          s:typo,          s:none, '',            s:none)
  call s:hi('DiagnosticOk',            s:green,         s:none, '',            s:none)

  call s:hi('DiagnosticVirtualTextError', s:red_error,   s:bg_error, 'italic', s:none)
  call s:hi('DiagnosticVirtualTextWarn',  s:warn_stripe, s:bg_warn,  'italic', s:none)
  call s:hi('DiagnosticVirtualTextInfo',  s:info,        s:bg_inlay, 'italic', s:none)
  call s:hi('DiagnosticVirtualTextHint',  s:typo,        s:bg_inlay, 'italic', s:none)

  call s:hi('DiagnosticUnderlineError', s:none,         s:none, 'undercurl',   s:red_error)
  call s:hi('DiagnosticUnderlineWarn',  s:none,         s:none, 'undercurl',   s:warn_stripe)
  call s:hi('DiagnosticUnderlineInfo',  s:none,         s:none, 'undercurl',   s:info)
  call s:hi('DiagnosticUnderlineHint',  s:none,         s:none, 'undercurl',   s:typo)
  call s:hi('DiagnosticUnnecessary',    s:fg_unused,    s:none, '',            s:none)
  call s:hi('DiagnosticDeprecated',     s:fg_deprecated, s:none, 'strikethrough', s:none)

  " GitSigns & Telescope
  call s:hi('GitSignsAdd',             s:vcs_added,        s:bg_gutter, '',    s:none)
  call s:hi('GitSignsChange',          s:vcs_modified,     s:bg_gutter, '',    s:none)
  call s:hi('GitSignsDelete',          s:vcs_deleted_diff, s:bg_gutter, '',    s:none)

  call s:hi('TelescopeNormal',         s:fg_ident,      s:bg_float,     '',    s:none)
  call s:hi('TelescopeBorder',         s:fg_border,     s:bg_float,     '',    s:none)
  call s:hi('TelescopePromptTitle',    s:purple,        s:bg_float,     'bold', s:none)
  call s:hi('TelescopeResultsTitle',   s:orange,        s:bg_float,     'bold', s:none)
  call s:hi('TelescopePreviewTitle',   s:green,         s:bg_float,     'bold', s:none)
  call s:hi('TelescopeSelection',      s:fg_field,      s:bg_selection, 'bold', s:none)
  call s:hi('TelescopeMatching',       s:cyan_link,     s:none,         'bold', s:none)

  " Neovim Terminal ANSI Colors
  let g:terminal_color_0  = '#202020'
  let g:terminal_color_1  = '#CC2929'
  let g:terminal_color_2  = '#4D9A05'
  let g:terminal_color_3  = '#C3A000'
  let g:terminal_color_4  = '#3464A3'
  let g:terminal_color_5  = '#754F7B'
  let g:terminal_color_6  = '#05979A'
  let g:terminal_color_7  = '#D0D0CE'
  let g:terminal_color_8  = '#80837C'
  let g:terminal_color_9  = '#EF2828'
  let g:terminal_color_10 = '#89E234'
  let g:terminal_color_11 = '#FBE84F'
  let g:terminal_color_12 = '#729ECF'
  let g:terminal_color_13 = '#AC7EA8'
  let g:terminal_color_14 = '#34E2E2'
  let g:terminal_color_15 = '#EDEDEB'
else
  " Vim 8+ Terminal ANSI Colors
  let g:terminal_ansi_colors = [
        \ '#202020', '#CC2929', '#4D9A05', '#C3A000',
        \ '#3464A3', '#754F7B', '#05979A', '#D0D0CE',
        \ '#80837C', '#EF2828', '#89E234', '#FBE84F',
        \ '#729ECF', '#AC7EA8', '#34E2E2', '#EDEDEB',
        \ ]
endif
