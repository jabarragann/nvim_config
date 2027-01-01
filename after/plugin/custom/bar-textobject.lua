-- Custom plugin - Claude Juan

-- i| and a|: text between two bars on the current line, e.g. \verb|code|
-- Like quotes, it uses the next pair if the cursor is before it.
-- While vim-table-mode is enabled, its own table cell i| and a| take over.
local function select_bars(around)
  local line = vim.api.nvim_get_current_line()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  col = col + 1 -- 1-based, like string positions

  local bars, before = {}, 0 -- before: number of bars left of the cursor
  for pos in line:gmatch("()|") do
    bars[#bars + 1] = pos
    if pos < col then before = before + 1 end
  end

  local first = math.max(before, 1)
  if line:sub(col, col) == "|" and before % 2 == 0 then
    first = before + 1 -- the cursor is on an opening bar
  end
  local left, right = bars[first], bars[first + 1]

  local visual = vim.fn.mode():match("[vV\22]")
  if not right or (not around and right == left + 1) then
    -- No pair, or nothing inside it: cancel the operator
    if not visual then vim.api.nvim_input("<Esc>") end
    return
  end
  if not around then left, right = left + 1, right - 1 end

  if visual then vim.cmd("normal! \27") end
  vim.api.nvim_win_set_cursor(0, { row, left - 1 })
  vim.cmd("normal! v")
  vim.api.nvim_win_set_cursor(0, { row, right - 1 })
end

vim.keymap.set({ "x", "o" }, "i|", function() select_bars(false) end, { desc = "Inside bars" })
vim.keymap.set({ "x", "o" }, "a|", function() select_bars(true) end, { desc = "Around bars" })
