# Joel's Monokai

Custom dark Monokai-inspired color scheme for JetBrains IDEs, Sublime Text, VS Code, and Vim / Neovim.

## Install

### JetBrains

1. Open **Settings → Editor → Color Scheme**.
2. Click the gear icon and choose **Import Scheme → IntelliJ IDEA color scheme (.icls)**.
3. Select [`jetbrains/joels-monokai.icls`](jetbrains/joels-monokai.icls).

### Sublime Text

1. Copy [`sublime/joels-monokai.sublime-color-scheme`](sublime/joels-monokai.sublime-color-scheme) and [`sublime/joels-monokai.sublime-theme`](sublime/joels-monokai.sublime-theme) into your `Packages/User/` folder.
2. Open the Command Palette and run **UI: Select Color Scheme** → `joels-monokai`.
3. Run **UI: Select Theme** → `joels-monokai.sublime-theme` for the matching UI chrome.

### VS Code

1. Copy or symlink [`vscode/`](vscode/package.json) to `~/.vscode/extensions/joels-monokai`.
2. Restart VS Code and select **Joel's Monokai** via **Preferences: Color Theme**.

### Vim & Neovim

1. Copy [`vim/joels-monokai.vim`](vim/joels-monokai.vim) to `~/.vim/colors/` (Vim) or `~/.config/nvim/colors/` (Neovim).
2. Enable truecolor and load the scheme in your config:

```vim
set termguicolors
colorscheme joels-monokai
```

## Main Colors

| Color | Swatch | Hex | Used For |
| --- | :---: | --- | --- |
| **Pink** | ![#FC618D](https://placehold.co/24x16/FC618D/FC618D.png) | `#FC618D` | Keywords, tags, Rust macros, CSS `!important` |
| **Green** | ![#8FDC8F](https://placehold.co/24x16/8FDC8F/8FDC8F.png) | `#8FDC8F` | Functions, methods, calls, predefined symbols |
| Green (bright) | ![#A7E22E](https://placehold.co/24x16/A7E22E/A7E22E.png) | `#A7E22E` | Python predefined dunders, Jade statements |
| Green (light) | ![#A9DC76](https://placehold.co/24x16/A9DC76/A9DC76.png) | `#A9DC76` | CSS class names |
| Green (muted) | ![#5FAF5F](https://placehold.co/24x16/5FAF5F/5FAF5F.png) | `#5FAF5F` | C/C++ preprocessor macros, console user input |
| **Cyan** | ![#78DCE8](https://placehold.co/24x16/78DCE8/78DCE8.png) | `#78DCE8` | Classes, structs, interfaces, types, attributes |
| Cyan (light) | ![#96E1EB](https://placehold.co/24x16/96E1EB/96E1EB.png) | `#96E1EB` | Bash external commands |
| **Yellow** | ![#E6DA74](https://placehold.co/24x16/E6DA74/E6DA74.png) | `#E6DA74` | Strings, chars, heredocs |
| Amber | ![#FFAF00](https://placehold.co/24x16/FFAF00/FFAF00.png) | `#FFAF00` | Labels, ignore file headers |
| **Purple** | ![#AB9DF2](https://placehold.co/24x16/AB9DF2/AB9DF2.png) | `#AB9DF2` | Numbers, constants, enums, string escapes, format specifiers |
| Purple (muted) | ![#9876AA](https://placehold.co/24x16/9876AA/9876AA.png) | `#9876AA` | Doc markup, regex character classes |
| Purple (template) | ![#AE8ABE](https://placehold.co/24x16/AE8ABE/AE8ABE.png) | `#AE8ABE` | Template variables |
| **Orange** | ![#DC9867](https://placehold.co/24x16/DC9867/DC9867.png) | `#DC9867` | Annotations, metadata, global/package variables, named arguments |
| Orange (bright) | ![#FC9867](https://placehold.co/24x16/FC9867/FC9867.png) | `#FC9867` | PHP, Blade, and Twig tags |
| Orange (coral) | ![#FD9353](https://placehold.co/24x16/FD9353/FD9353.png) | `#FD9353` | Markdown headings, HTTP request parameters |
| Orange (peach) | ![#F0B070](https://placehold.co/24x16/F0B070/F0B070.png) | `#F0B070` | Bash heredoc delimiters, Angular bindings |
| Orange (dark) | ![#D75F00](https://placehold.co/24x16/D75F00/D75F00.png) | `#D75F00` | C/C++ and Swift directives, Go comment keywords |
| **Blue** | ![#73B9F0](https://placehold.co/24x16/73B9F0/73B9F0.png) | `#73B9F0` | C/C++ typedefs |
| Blue (muted) | ![#6897BB](https://placehold.co/24x16/6897BB/6897BB.png) | `#6897BB` | Regex delimiters, injected code |
| Blue (bright) | ![#50AFFF](https://placehold.co/24x16/50AFFF/50AFFF.png) | `#50AFFF` | Markdown inline code |
| Blue (link) | ![#287BDE](https://placehold.co/24x16/287BDE/287BDE.png) | `#287BDE` | Hyperlinks, CSS URLs (`#589DF6` for Ctrl+click) |
| **Red** | ![#DC322C](https://placehold.co/24x16/DC322C/DC322C.png) | `#DC322C` | Bad characters, invalid string escapes |
| Red (crimson) | ![#D1243B](https://placehold.co/24x16/D1243B/D1243B.png) | `#D1243B` | Unmatched braces |

## Editor & Neutrals

### Surfaces & UI

| Element | Swatch | Hex | Notes |
| --- | :---: | --- | --- |
| Editor background | ![#222222](https://placehold.co/24x16/222222/222222.png) | `#222222` | Main canvas |
| Gutter background | ![#1E1E1E](https://placehold.co/24x16/1E1E1E/1E1E1E.png) | `#1E1E1E` | Line number gutter |
| Caret row | ![#242424](https://placehold.co/24x16/242424/242424.png) | `#242424` | Current line highlight |
| Console background | ![#1A1A1A](https://placehold.co/24x16/1A1A1A/1A1A1A.png) | `#1A1A1A` | Terminal / run console |
| Selection background | ![#4B313A](https://placehold.co/24x16/4B313A/4B313A.png) | `#4B313A` | Highlighted text |
| Caret | ![#BBBBBB](https://placehold.co/24x16/BBBBBB/BBBBBB.png) | `#BBBBBB` | Cursor & breadcrumbs |
| Line numbers | ![#606366](https://placehold.co/24x16/606366/606366.png) | `#606366` | Active line: `#A4A3A3` |
| Indent guides | ![#373737](https://placehold.co/24x16/373737/373737.png) | `#373737` | Selected guide & whitespace: `#505050` |

### Text, Punctuation & Comments

| Element | Swatch | Hex | Notes |
| --- | :---: | --- | --- |
| Default text | ![#C8C8C8](https://placehold.co/24x16/C8C8C8/C8C8C8.png) | `#C8C8C8` | Base text & template language |
| Variables & fields | ![#DCDCDC](https://placehold.co/24x16/DCDCDC/DCDCDC.png) | `#DCDCDC` | Local variables, instance/static fields, properties |
| Parameters | ![#E5DCDC](https://placehold.co/24x16/E5DCDC/E5DCDC.png) | `#E5DCDC` | Function & method parameters |
| Identifiers & modules | ![#D5D5D5](https://placehold.co/24x16/D5D5D5/D5D5D5.png) | `#D5D5D5` | General identifiers, namespaces, Go packages, Rust modules |
| `this` / `self` / `super` | ![#A0A0A0](https://placehold.co/24x16/A0A0A0/A0A0A0.png) | `#A0A0A0` | Receivers and self references |
| Operators & punctuation | ![#909090](https://placehold.co/24x16/909090/909090.png) | `#909090` | Braces, brackets, parens, commas, dots, semicolons, operators |
| Comments | ![#78736E](https://placehold.co/24x16/78736E/78736E.png) | `#78736E` | Line, block, and doc comments (italic); inlay hints (`#2F2F2F` bg) |
| Doc tags | ![#808080](https://placehold.co/24x16/808080/808080.png) | `#808080` | Doc comment tags & values |
| Shebangs | ![#959595](https://placehold.co/24x16/959595/959595.png) | `#959595` | Bash and Swift shebang lines |
| TODO | ![#FF8700](https://placehold.co/24x16/FF8700/FF8700.png) | `#FF8700` | TODO comments (italic, `#0977AB` stripe) |

## Search, Caret & Folding

| Element | Swatch | Hex | Role |
| --- | :---: | --- | --- |
| Search result | ![#155221](https://placehold.co/24x16/155221/155221.png) | `#155221` | Background |
| Search result (stripe) | ![#00530D](https://placehold.co/24x16/00530D/00530D.png) | `#00530D` | Error stripe |
| Search result (write) | ![#532B2E](https://placehold.co/24x16/532B2E/532B2E.png) | `#532B2E` | Background (`#8D4457` stripe) |
| Text search result | ![#32593D](https://placehold.co/24x16/32593D/32593D.png) | `#32593D` | Background |
| Text search result (stripe) | ![#61936F](https://placehold.co/24x16/61936F/61936F.png) | `#61936F` | Error stripe |
| Text search result (effect) | ![#3C704B](https://placehold.co/24x16/3C704B/3C704B.png) | `#3C704B` | Border / effect |
| Identifier under caret | ![#4B4D4D](https://placehold.co/24x16/4B4D4D/4B4D4D.png) | `#4B4D4D` | Background (`#036B13` stripe) |
| Identifier under caret (write) | ![#40332B](https://placehold.co/24x16/40332B/40332B.png) | `#40332B` | Background (`#B56277` stripe) |
| Matched brace | ![#3B514D](https://placehold.co/24x16/3B514D/3B514D.png) | `#3B514D` | Background (`#FFEF28` foreground) |
| Folded text (fg) | ![#808080](https://placehold.co/24x16/808080/808080.png) | `#808080` | Foreground |
| Folded text (bg) | ![#3A3A3A](https://placehold.co/24x16/3A3A3A/3A3A3A.png) | `#3A3A3A` | Background (`#43474A` border) |

## Code Inspections

| Inspection | Swatch | Hex | Role |
| --- | :---: | --- | --- |
| Error (stripe) | ![#9E2927](https://placehold.co/24x16/9E2927/9E2927.png) | `#9E2927` | Error stripe |
| Error (effect) | ![#BC3F3C](https://placehold.co/24x16/BC3F3C/BC3F3C.png) | `#BC3F3C` | Underline / effect |
| Warning (bg) | ![#45413A](https://placehold.co/24x16/45413A/45413A.png) | `#45413A` | Background |
| Warning (stripe) | ![#BE9117](https://placehold.co/24x16/BE9117/BE9117.png) | `#BE9117` | Error stripe |
| Weak warning / Info | ![#AEAE80](https://placehold.co/24x16/AEAE80/AEAE80.png) | `#AEAE80` | Effect (`#74715E` stripe) |
| Deprecated symbol | ![#C8C8C8](https://placehold.co/24x16/C8C8C8/C8C8C8.png) | `#C8C8C8` | Strikethrough effect |
| Marked for removal | ![#BC3F3C](https://placehold.co/24x16/BC3F3C/BC3F3C.png) | `#BC3F3C` | Strikethrough effect |
| Unused symbol | ![#727072](https://placehold.co/24x16/727072/727072.png) | `#727072` | Foreground |
| Unknown symbol | ![#B33F3C](https://placehold.co/24x16/B33F3C/B33F3C.png) | `#B33F3C` | Foreground |
| Runtime error | ![#F49810](https://placehold.co/24x16/F49810/F49810.png) | `#F49810` | Effect (`#9E2927` stripe) |
| Server error / warning | ![#F49810](https://placehold.co/24x16/F49810/F49810.png) | `#F49810` | Effect (`#B06100` stripe) |
| Duplicate from server | ![#5E5339](https://placehold.co/24x16/5E5339/5E5339.png) | `#5E5339` | Background |
| Typo | ![#659C6B](https://placehold.co/24x16/659C6B/659C6B.png) | `#659C6B` | Underline effect |
| Grammar error | ![#713D40](https://placehold.co/24x16/713D40/713D40.png) | `#713D40` | Underline effect |

## VCS File Status

| Status | Swatch | Hex |
| --- | :---: | --- |
| Added | ![#C3E887](https://placehold.co/24x16/C3E887/C3E887.png) | `#C3E887` |
| Modified | ![#80CBC4](https://placehold.co/24x16/80CBC4/80CBC4.png) | `#80CBC4` |
| Deleted | ![#F77669](https://placehold.co/24x16/F77669/F77669.png) | `#F77669` |
| Merged | ![#C792EA](https://placehold.co/24x16/C792EA/C792EA.png) | `#C792EA` |
| Merge conflict | ![#FC9867](https://placehold.co/24x16/FC9867/FC9867.png) | `#FC9867` |
| Ignored | ![#AB7967](https://placehold.co/24x16/AB7967/AB7967.png) | `#AB7967` |
