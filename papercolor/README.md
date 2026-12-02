# Joel's PaperColor

Custom dark PaperColor / Monokai hybrid color scheme for JetBrains IDEs, Sublime Text, VS Code, and Vim / Neovim.

## Install

### JetBrains

1. Open **Settings → Editor → Color Scheme**.
2. Click the gear icon and choose **Import Scheme → IntelliJ IDEA color scheme (.icls)**.
3. Select [`jetbrains/joels-papercolor.icls`](jetbrains/joels-papercolor.icls).

### Sublime Text

1. Copy [`sublime/joels-papercolor.sublime-color-scheme`](sublime/joels-papercolor.sublime-color-scheme) and [`sublime/joels-papercolor.sublime-theme`](sublime/joels-papercolor.sublime-theme) into your `Packages/User/` folder.
2. Open the Command Palette and run **UI: Select Color Scheme** → `joels-papercolor`.
3. Run **UI: Select Theme** → `joels-papercolor.sublime-theme` for the matching UI chrome.

### VS Code

1. Copy or symlink [`vscode/`](vscode/package.json) to `~/.vscode/extensions/joels-papercolor`.
2. Restart VS Code and select **Joel's PaperColor** via **Preferences: Color Theme**.

### Vim & Neovim

1. Copy [`vim/joels-papercolor.vim`](vim/joels-papercolor.vim) to `~/.vim/colors/` (Vim) or `~/.config/nvim/colors/` (Neovim).
2. Enable truecolor and load the scheme in your config:

```vim
set termguicolors
colorscheme joels-papercolor
```

## Main Colors

| Color | Swatch | Hex | Used For |
| --- | :---: | --- | --- |
| **Purple** | ![#AF87D7](https://placehold.co/24x16/AF87D7/AF87D7.png) | `#AF87D7` | Keywords, CSS tag names |
| Purple (muted) | ![#9876AA](https://placehold.co/24x16/9876AA/9876AA.png) | `#9876AA` | Doc markup, regex character classes |
| Purple (violet) | ![#948AE3](https://placehold.co/24x16/948AE3/948AE3.png) | `#948AE3` | CSS colors, SQL null |
| Purple (bright) | ![#AE81FF](https://placehold.co/24x16/AE81FF/AE81FF.png) | `#AE81FF` | Markdown code spans, ignore syntax |
| **Pink** | ![#FC618D](https://placehold.co/24x16/FC618D/FC618D.png) | `#FC618D` | Numbers, constants, entities, tags, string escapes |
| Pink (magenta) | ![#FF5FAF](https://placehold.co/24x16/FF5FAF/FF5FAF.png) | `#FF5FAF` | CSS `!important`, Sass mixins & defaults |
| **Green** | ![#7BD88F](https://placehold.co/24x16/7BD88F/7BD88F.png) | `#7BD88F` | Functions, methods, predefined symbols |
| Green (lime) | ![#AFD700](https://placehold.co/24x16/AFD700/AFD700.png) | `#AFD700` | CSS strings, HTML attribute values |
| Green (bright) | ![#A7E22E](https://placehold.co/24x16/A7E22E/A7E22E.png) | `#A7E22E` | Python predefined definitions, Jade statements |
| Green (muted) | ![#5FAF5F](https://placehold.co/24x16/5FAF5F/5FAF5F.png) | `#5FAF5F` | Console user input |
| **Orange** | ![#F59762](https://placehold.co/24x16/F59762/F59762.png) | `#F59762` | Classes, interfaces, PHP & Blade tags |
| Orange (coral) | ![#FD9353](https://placehold.co/24x16/FD9353/FD9353.png) | `#FD9353` | Markdown headings, HTTP request parameters |
| Orange (peach) | ![#F0B070](https://placehold.co/24x16/F0B070/F0B070.png) | `#F0B070` | Bash heredoc delimiters, Angular bindings |
| Orange (amber) | ![#FFAF00](https://placehold.co/24x16/FFAF00/FFAF00.png) | `#FFAF00` | Attributes, labels, CSS classes & attributes |
| Orange (tangerine) | ![#FE9720](https://placehold.co/24x16/FE9720/FE9720.png) | `#FE9720` | Type parameters, ignore headers |
| **Yellow** | ![#D2BE5F](https://placehold.co/24x16/D2BE5F/D2BE5F.png) | `#D2BE5F` | Strings, CSS pseudo-selectors |
| Yellow (bright) | ![#E6DA74](https://placehold.co/24x16/E6DA74/E6DA74.png) | `#E6DA74` | Bash backquotes & heredocs, Less variables |
| **Cyan** | ![#00AFAF](https://placehold.co/24x16/00AFAF/00AFAF.png) | `#00AFAF` | Operators, CSS identifiers & property values |
| Cyan (bright) | ![#78DCE8](https://placehold.co/24x16/78DCE8/78DCE8.png) | `#78DCE8` | JS/TS classes & vars, HTTP headers |
| Cyan (link) | ![#82E9F5](https://placehold.co/24x16/82E9F5/82E9F5.png) | `#82E9F5` | Hyperlinks, Ctrl+click, CSS URLs |
| **Blue** | ![#50AFFF](https://placehold.co/24x16/50AFFF/50AFFF.png) | `#50AFFF` | Metadata, CSS `#id` selectors |
| Blue (muted) | ![#6897BB](https://placehold.co/24x16/6897BB/6897BB.png) | `#6897BB` | Global variables, regex, injected languages |
| Blue (followed) | ![#287BDE](https://placehold.co/24x16/287BDE/287BDE.png) | `#287BDE` | Followed hyperlinks |
| **Red** | ![#DC322C](https://placehold.co/24x16/DC322C/DC322C.png) | `#DC322C` | Bad characters, invalid string escapes, error stripe |
| Red (crimson) | ![#D1243B](https://placehold.co/24x16/D1243B/D1243B.png) | `#D1243B` | Unmatched braces |

## Editor & Neutrals

### Surfaces & UI

| Element | Swatch | Hex | Notes |
| --- | :---: | --- | --- |
| Editor & console background | ![#202020](https://placehold.co/24x16/202020/202020.png) | `#202020` | Main canvas, console, readonly bg |
| Gutter background | ![#1D1D1D](https://placehold.co/24x16/1D1D1D/1D1D1D.png) | `#1D1D1D` | Line number gutter |
| Selection background | ![#504569](https://placehold.co/24x16/504569/504569.png) | `#504569` | Highlighted text |
| Caret | ![#BBBBBB](https://placehold.co/24x16/BBBBBB/BBBBBB.png) | `#BBBBBB` | Cursor |
| Indent guides | ![#373737](https://placehold.co/24x16/373737/373737.png) | `#373737` | Selected guide & whitespace: `#505050` |
| Tearline | ![#45413A](https://placehold.co/24x16/45413A/45413A.png) | `#45413A` | Selected tearline: `#CC9900` |

### Text, Punctuation & Comments

| Element | Swatch | Hex | Notes |
| --- | :---: | --- | --- |
| Default text | ![#DDDDDD](https://placehold.co/24x16/DDDDDD/DDDDDD.png) | `#DDDDDD` | Base text & console output |
| Identifiers & parameters | ![#E0E0E0](https://placehold.co/24x16/E0E0E0/E0E0E0.png) | `#E0E0E0` | General identifiers & parameters |
| Instance & static fields | ![#F0F0F0](https://placehold.co/24x16/F0F0F0/F0F0F0.png) | `#F0F0F0` | Object and class fields |
| Template language | ![#C6C6C6](https://placehold.co/24x16/C6C6C6/C6C6C6.png) | `#C6C6C6` | Template variable: `#F0C8C0` |
| `this` / `self` / `super` | ![#A5AAAF](https://placehold.co/24x16/A5AAAF/A5AAAF.png) | `#A5AAAF` | Java/PHP (`#BAB6C0` in JS) |
| Punctuation | ![#999999](https://placehold.co/24x16/999999/999999.png) | `#999999` | Commas, dots, semicolons, HTML tags |
| Brackets & braces | ![#808080](https://placehold.co/24x16/808080/808080.png) | `#808080` | Braces, brackets, parens |
| Comments | ![#777470](https://placehold.co/24x16/777470/777470.png) | `#777470` | Line, block, and doc comments (italic) |
| Doc tags | ![#888888](https://placehold.co/24x16/888888/888888.png) | `#888888` | Doc comment tags & values |
| Shebangs | ![#959595](https://placehold.co/24x16/959595/959595.png) | `#959595` | Bash shebangs, Sass interpolation |
| TODO | ![#FF8700](https://placehold.co/24x16/FF8700/FF8700.png) | `#FF8700` | TODO comments (italic & stripe) |

## Search, Caret & Folding

| Element | Swatch | Hex | Role |
| --- | :---: | --- | --- |
| Search result | ![#155221](https://placehold.co/24x16/155221/155221.png) | `#155221` | Background (`#00530D` stripe) |
| Search result (write) | ![#532B2E](https://placehold.co/24x16/532B2E/532B2E.png) | `#532B2E` | Background (`#8D4457` stripe) |
| Text search result | ![#32593D](https://placehold.co/24x16/32593D/32593D.png) | `#32593D` | Background |
| Text search result (stripe) | ![#61936F](https://placehold.co/24x16/61936F/61936F.png) | `#61936F` | Error stripe |
| Text search result (effect) | ![#3C704B](https://placehold.co/24x16/3C704B/3C704B.png) | `#3C704B` | Border / effect |
| Identifier under caret | ![#344134](https://placehold.co/24x16/344134/344134.png) | `#344134` | Background (`#036B13` stripe) |
| Identifier under caret (write) | ![#40332B](https://placehold.co/24x16/40332B/40332B.png) | `#40332B` | Background (`#B56277` stripe) |
| Matched brace | ![#3B514D](https://placehold.co/24x16/3B514D/3B514D.png) | `#3B514D` | Background |
| Folded text (fg) | ![#808080](https://placehold.co/24x16/808080/808080.png) | `#808080` | Foreground |
| Folded text (bg) | ![#3A3A3A](https://placehold.co/24x16/3A3A3A/3A3A3A.png) | `#3A3A3A` | Background (`#43474A` border) |

## Code Inspections

| Inspection | Swatch | Hex | Role |
| --- | :---: | --- | --- |
| Error (stripe) | ![#DC322C](https://placehold.co/24x16/DC322C/DC322C.png) | `#DC322C` | Error stripe |
| Error (effect) | ![#BC3F3C](https://placehold.co/24x16/BC3F3C/BC3F3C.png) | `#BC3F3C` | Underline / effect |
| Warning (bg) | ![#45413A](https://placehold.co/24x16/45413A/45413A.png) | `#45413A` | Background |
| Warning (stripe) | ![#BE9117](https://placehold.co/24x16/BE9117/BE9117.png) | `#BE9117` | Error stripe |
| Weak warning / Info | ![#AEAE80](https://placehold.co/24x16/AEAE80/AEAE80.png) | `#AEAE80` | Effect (`#74715E` stripe) |
| Deprecated symbol | ![#C3C3C3](https://placehold.co/24x16/C3C3C3/C3C3C3.png) | `#C3C3C3` | Strikethrough effect |
| Marked for removal | ![#BC3F3C](https://placehold.co/24x16/BC3F3C/BC3F3C.png) | `#BC3F3C` | Strikethrough effect |
| Unused symbol | ![#727072](https://placehold.co/24x16/727072/727072.png) | `#727072` | Foreground |
| Unknown symbol | ![#B33F3C](https://placehold.co/24x16/B33F3C/B33F3C.png) | `#B33F3C` | Foreground |
| Runtime error | ![#F49810](https://placehold.co/24x16/F49810/F49810.png) | `#F49810` | Effect (`#9E2927` stripe) |
| Server error / warning | ![#F49810](https://placehold.co/24x16/F49810/F49810.png) | `#F49810` | Effect (`#B06100` stripe) |
| Duplicate from server | ![#5E5339](https://placehold.co/24x16/5E5339/5E5339.png) | `#5E5339` | Background |
| Typo | ![#659C6B](https://placehold.co/24x16/659C6B/659C6B.png) | `#659C6B` | Underline effect |

## Diff & Merge

| Change | Swatch | Hex | Role |
| --- | :---: | --- | --- |
| Modified | ![#12404B](https://placehold.co/24x16/12404B/12404B.png) | `#12404B` | Background (`#43698D` stripe, `#374752` gutter) |
| Inserted | ![#294436](https://placehold.co/24x16/294436/294436.png) | `#294436` | Background (`#447152` stripe, `#295622` gutter) |
| Deleted | ![#41454B](https://placehold.co/24x16/41454B/41454B.png) | `#41454B` | Background (`#656E76` stripe & gutter) |
| Conflict | ![#4B1515](https://placehold.co/24x16/4B1515/4B1515.png) | `#4B1515` | Background (`#B03435` stripe) |
| Separator | ![#141414](https://placehold.co/24x16/141414/141414.png) | `#141414` | Diff separator background |

## VCS File Status

| Status | Swatch | Hex |
| --- | :---: | --- |
| Added | ![#C3E88D](https://placehold.co/24x16/C3E88D/C3E88D.png) | `#C3E88D` |
| Modified | ![#80CBC4](https://placehold.co/24x16/80CBC4/80CBC4.png) | `#80CBC4` |
| Deleted | ![#808080](https://placehold.co/24x16/808080/808080.png) | `#808080` |
| Merged | ![#C792EA](https://placehold.co/24x16/C792EA/C792EA.png) | `#C792EA` |
| Merge conflict | ![#FC9867](https://placehold.co/24x16/FC9867/FC9867.png) | `#FC9867` |
| Ignored | ![#AB7967](https://placehold.co/24x16/AB7967/AB7967.png) | `#AB7967` |
