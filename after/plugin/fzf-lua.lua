local builtin = require("fzf-lua")

local function project_files()
  vim.fn.system("git rev-parse --is-inside-work-tree 2>/dev/null")
  if vim.v.shell_error == 0 then
    -- Tracked + untracked files, excluding anything matched by .gitignore
    builtin.git_files({ cmd = "git ls-files --cached --others --exclude-standard" })
  else
    builtin.files()
  end
end

vim.keymap.set("n", "<C-p>", project_files, { desc = "Find project files" })

-- Improve this keymaps.
-- check if the there is a git project and if there is use git_files instead of files for <C-P>.
-- vim.keymap.set('n', '<C-p>', builtin.files, { desc = "Fzf Files" }) 

-- Freed <leader>g for the <leader>g* Neogit/Diffview maps (after/plugin/git_tools.lua).
-- <C-p> already opens git files inside a repo.
-- vim.keymap.set('n', '<leader>g', builtin.git_files, { desc = "FZF git Files" }) 
vim.keymap.set('n', '<leader>b', builtin.buffers, { desc = "FZF buffer Files" }) 

-- Grep across the project
vim.keymap.set("n", "<leader>/", builtin.live_grep, { desc = "FZF live grep" })
vim.keymap.set("n", "<leader>*", builtin.grep_cword, { desc = "FZF grep word under cursor" })
vim.keymap.set("x", "<leader>/", builtin.grep_visual, { desc = "FZF grep selection" })

-- Other pickers, under <leader>f (find)
vim.keymap.set("n", "<leader>:", builtin.command_history, { desc = "FZF command history" })
vim.keymap.set("n", "<leader>fr", builtin.resume, { desc = "FZF resume last picker" })
vim.keymap.set("n", "<leader>fc", builtin.commands, { desc = "FZF commands" })
vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "FZF keymaps" })
vim.keymap.set("n", "<leader>ff", builtin.builtin, { desc = "FZF all pickers" })
-- vim.keymap.set("n", "<leader>fh", builtin.helptags, { desc = "FZF help" })
-- vim.keymap.set("n", "<leader>fo", builtin.oldfiles, { desc = "FZF recent files" })
-- vim.keymap.set("n", "<leader>fb", builtin.blines, { desc = "FZF lines in buffer" })
-- vim.keymap.set("n", "<leader>fd", builtin.diagnostics_document, { desc = "FZF diagnostics" })
-- vim.keymap.set("n", "<leader>fs", builtin.lsp_document_symbols, { desc = "FZF symbols" })
