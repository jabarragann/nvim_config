-- Custom plugin - Claude Juan
-- TODO:
-- 1. navigation needs gj and gk for wrapped lines
-- 2. NO strikethrough for deleted words, just red text.

-- :ProseDiff [git diff args]: word diff of the current file in a split
-- (default: against HEAD). It reads the file on disk, so save first.
-- In the split: ]c / [c jump between changes, q closes it.
--
-- Workflow for reviewing AI edits
-- 1. Commit your text before the AI touches it. That's your clean "before" version.
-- 2. Let the AI edit the file, then reload it in Neovim with :e.
-- 3. Run :ProseDiff. The marked-up text opens in a split beside your file.
-- 4. Press ]c for the next change and [c for the previous one. A replaced word counts as one stop.
-- 5. If you don't like a change, press Ctrl-w w to switch to your file and fix it there. The marked-up view is read-only.
-- 6. Save and run :ProseDiff again to check, then commit. q closes the view.

vim.api.nvim_create_user_command("ProseDiff", function(o)
  local file = vim.fn.expand("%:p")
  local cmd = { "git", "diff", "--no-color", "--word-diff=plain",
    "--word-diff-regex=[[:alnum:]]+|[^[:space:]]", "-U99999" }

  vim.list_extend(cmd, #o.fargs > 0 and o.fargs or { "HEAD" })
  vim.list_extend(cmd, { "--", vim.fs.basename(file) })
  local res = vim.system(cmd, { cwd = vim.fs.dirname(file), text = true }):wait()
  if res.code ~= 0 then return vim.notify(res.stderr, vim.log.levels.ERROR) end
  if res.stdout == "" then return vim.notify("No changes") end

  -- Drop Git's header, keep the text
  local lines = vim.split(res.stdout, "\n", { trimempty = true })
  while #lines > 0 and not lines[1]:match("^@@") do table.remove(lines, 1) end
  table.remove(lines, 1)

  vim.cmd("vnew")
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.bo.buftype, vim.bo.bufhidden = "nofile", "wipe"
  vim.bo.modifiable, vim.bo.synmaxcol = false, 0
  vim.opt_local.wrap = true
  vim.opt_local.linebreak = true
  vim.opt_local.conceallevel = 2
  vim.opt_local.concealcursor = "nc"

  vim.api.nvim_set_hl(0, "ProseDel", { fg = "#d1495b", strikethrough = true })
  vim.api.nvim_set_hl(0, "ProseAdd", { fg = "#2e9e5b", underline = true })
  vim.cmd([[syntax region ProseDel matchgroup=Conceal start=/\[-/ end=/-\]/ oneline concealends]])
  vim.cmd([[syntax region ProseAdd matchgroup=Conceal start=/{+/ end=/+}/ oneline concealends]])

  local change = [[\[-.\{-}-\]\|\%(-\]\)\@<!{+.\{-}+}]]
  vim.keymap.set("n", "]c", function() vim.fn.search(change, "W") end, { buffer = true })
  vim.keymap.set("n", "[c", function() vim.fn.search(change, "bW") end, { buffer = true })
  vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = true })
end, { nargs = "*", desc = "Word diff of the current file" })

-- vim.keymap.set("n", "<leader>gw", "<cmd>ProseDiff<CR>", { desc = "Prose word diff" })
