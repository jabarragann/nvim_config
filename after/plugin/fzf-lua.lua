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
