-- nvim-treesitter-textobjects (`main` branch).
-- Captures available per language: BUILTIN_TEXTOBJECTS.md in the plugin repo.

-- Python ftplugin defines buffer-local ]] [[ ]m [m that would shadow the moves below
vim.g.no_python_maps = true

require("nvim-treesitter-textobjects").setup({
  select = { lookahead = true }, -- jump forward to the next object if not inside one
  move = { set_jumps = true },   -- add moves to the jumplist
})

local select = require("nvim-treesitter-textobjects.select")
local move = require("nvim-treesitter-textobjects.move")
local swap = require("nvim-treesitter-textobjects.swap")

-- Select (use with any operator: d, c, y, v, ys, ...)
local function sel(capture)
  return function() select.select_textobject(capture, "textobjects") end
end
vim.keymap.set({ "x", "o" }, "af", sel("@function.outer"))
vim.keymap.set({ "x", "o" }, "if", sel("@function.inner"))
vim.keymap.set({ "x", "o" }, "ac", sel("@class.outer"))
vim.keymap.set({ "x", "o" }, "ic", sel("@class.inner"))
vim.keymap.set({ "x", "o" }, "aa", sel("@parameter.outer"))
vim.keymap.set({ "x", "o" }, "ia", sel("@parameter.inner"))

-- Move: ]m [m next/prev function, ]] [[ next/prev class
vim.keymap.set({ "n", "x", "o" }, "]m", function() move.goto_next_start("@function.outer", "textobjects") end)
vim.keymap.set({ "n", "x", "o" }, "[m", function() move.goto_previous_start("@function.outer", "textobjects") end)
vim.keymap.set({ "n", "x", "o" }, "]]", function() move.goto_next_start("@class.outer", "textobjects") end)
vim.keymap.set({ "n", "x", "o" }, "[[", function() move.goto_previous_start("@class.outer", "textobjects") end)

-- Repeat the last move with ; (forward) and , (backward), e.g. ]m ; ; ,
-- f F t T are routed through the same mechanism so ; , keep working for them
local ts_repeat_move = require("nvim-treesitter-textobjects.repeatable_move")
vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat_move.repeat_last_move_next)
vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat_move.repeat_last_move_previous)
vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat_move.builtin_f_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat_move.builtin_F_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat_move.builtin_t_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat_move.builtin_T_expr, { expr = true })

-- Swap argument with next / previous
vim.keymap.set("n", "<leader>a", function() swap.swap_next("@parameter.inner") end)
vim.keymap.set("n", "<leader>A", function() swap.swap_previous("@parameter.inner") end)
