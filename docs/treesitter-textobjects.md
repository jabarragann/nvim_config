# Treesitter text objects

Config: `after/plugin/treesitter-textobjects.lua`.

The keys are `af`/`if` (function), `ac`/`ic` (class), `aa`/`ia` (argument) and
the moves `]m`/`[m`/`]]`/`[[`. They combine with every operator you already know.

## Editing functions and classes

| Keys           | What happens                                                     |
|----------------|------------------------------------------------------------------|
| `daf`          | Delete the whole function under the cursor, including decorators |
| `cif`          | Clear the body and start typing a new one. The `def` line stays  |
| `yaf` then `p` | Copy a function and paste it elsewhere                           |
| `vaf`          | Select the function to look at it or act on it                   |
| `=af`          | Re-indent the function                                           |
| `>ic` / `<ic`  | Indent or dedent a class body                                    |
| `yac`          | Copy a whole class                                               |

With `lookahead`, you don't need to be inside the object. If the cursor is above
a function, `daf` acts on the next one.

## Editing arguments (the most useful in daily work)

```python
plot(x, y, color="red", linewidth=2)
```

| Cursor on | Keys                | Result                                                    |
|-----------|---------------------|-----------------------------------------------------------|
| `y`       | `daa`               | `plot(x, color="red", linewidth=2)`. The comma is handled |
| `"red"`   | `cia`               | Clears `color="red"` and leaves you in insert mode        |
| `x`       | `<leader>a`         | `plot(y, x, color="red", linewidth=2)`                    |
| `x`       | `<leader>a` `.` `.` | Keeps moving `x` right, one argument per `.`              |
| `y`       | `ysia"`             | `plot(x, "y", color="red", linewidth=2)`                  |

`aa`/`ia` also work on list, tuple, dict and set items, function parameters and
`from x import a, b, c`. So `daa` removes an item from `[1, 2, 3]` and
`<leader>a` reorders dict entries.

## Moving around

| Keys        | Jump                                                                    |
|-------------|-------------------------------------------------------------------------|
| `]m` / `[m` | Start of the next / previous function, including methods inside classes |
| `]]` / `[[` | Start of the next / previous class                                      |
| `<C-o>`     | Jump back to where you were (enabled by `set_jumps`)                    |
| `5]m`       | Jump 5 functions ahead                                                  |

The moves also work as motions after an operator:

- `d]m`: delete from the cursor up to the next function.
- `y[[`: yank from the cursor back to the start of the class.

## Combining them

- **Move a function to another spot:** `daf`, then `]m` to the target, then `P`.
- **Duplicate a method to make a variant:** `yaf`, then `]m`, `P`, then `cif` to
  rewrite the copy's body.
- **Fold one function:** `zc` works without this plugin (your treesitter folds).
  `]m` + `zc` jumps and folds.
- **Visually grow a selection:** `via` selects an argument, `af` then expands to
  the enclosing function, and `ac` to the class.
- **Comment out a function:** `gcaf`. Neovim's built-in `gc` is an operator too.

## Adding more

Add one-line maps in `after/plugin/treesitter-textobjects.lua`. Good Python
candidates are `al`/`il` (`@loop`), `ai`/`ii` (`@conditional`), and `]a`/`[a`
to jump between arguments, though vim-unimpaired already uses `]a` for the
argument list.
