# VimTeX

Config: `lua/plugins/vimtex.lua` and `after/ftplugin/tex.lua`.
Practice file: `~/learning/vimtex_sample/main.tex`.

The VimTeX prefix is `\l` (backslash, then `l`), because `maplocalleader` is not set.

## Forward and backward search

Run `./compile.sh main.tex` first. Search uses the SyncTeX file that this
creates next to the PDF, so recompile after editing.

### Forward search: Neovim to Skim

1. Put the cursor on a sentence.
2. Press `\lv` in normal mode (or run `:VimtexView`).
3. Skim opens `pdf/main.pdf` at that sentence.

### Backward search: Skim to Neovim

Skim must be set up once, in Settings, Sync tab, with the Custom preset.

1. Keep the `.tex` file open in Neovim.
2. In Skim, hold Shift and Command and click a sentence.
3. The cursor in Neovim jumps to its source line.

## Surroundings

### Commands

| Keys          | Action                                            |
|---------------|---------------------------------------------------|
| `dsc`         | delete the surrounding command                    |
| `csc`         | change its name (type the new name, then Enter)   |
| `<F7>`        | add a command around the word or visual selection |
| `dic` / `dac` | delete the command's text, or the whole command   |

With nested commands, put the cursor on the name of the one you want to edit:

```latex
\change{\textbf{\textit{Temporal head:}}} predicts the \change{next} frame.
```

To wrap two words, select them with `viwe`, press `<F7>` and type `change`:

```latex
Spatial head   ->   \change{Spatial head}
```

### Environments

| Keys          | Action                                      |
|---------------|---------------------------------------------|
| `dse`         | delete the surrounding environment          |
| `cse`         | change it                                   |
| `<F6>`        | add one around the line or visual selection |
| `die` / `dae` | delete its contents, or all of it           |

Example: inside an `itemize` list, use `cse` and type `enumerate`.

### Math and delimiters

| Keys          | Action                                       |
|---------------|----------------------------------------------|
| `ds$` / `cs$` | delete or change the surrounding math        |
| `ts$`         | toggle inline and display math               |
| `dsd` / `csd` | delete or change the delimiters              |
| `tsd`         | toggle plain and `\left...\right` delimiters |
| `di$` / `da$` | delete the math contents, or all of it       |

Example to try them on: `$(f(x) = (a + b)^2)$`

## Table of contents

### Open the overview

| Keys               | Action                                      |
|--------------------|---------------------------------------------|
| `\lt`              | open the table of contents in a side window |
| `\lT`              | toggle the window                           |
| `j` / `k`          | move between entries                        |
| `<CR>` / `<Space>` | jump to an entry                            |

It lists sections, labels, included files and TODO comments, and needs no
compilation. The help at the top of the window shows its other keys.

### Move without the overview

| Keys        | Action                                     |
|-------------|--------------------------------------------|
| `]]` / `[[` | next or previous section                   |
| `]m` / `[m` | next or previous environment               |
| `]n` / `[n` | next or previous math                      |
| `%`         | matching `\begin` and `\end`, or delimiter |

## Summary for Juan

* To create an environment use `<F6>`. Environments have `\begin` and `\end`.
* To create a command use `<F7>`. Commands are one line.
* To accept a word with Copilot use `<C-l>` in insert mode.
* To quickly create `\item` for many lines, select the lines and run `:'<,'>norm! I\item ` (with a space at the end).
* To access the vim command history: `q:`
* To search the vim command history: `:FzfLua command_history` or `<leader>:`
* To add inline code (`\verb|...|`), select the text and use `Sv`. On a word: `ysiwv`
* To add inline math (`$...$`), select the text and use `S$`. On a word: `ysiw$`
