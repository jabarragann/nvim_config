gitsigns = require("gitsigns")

-- Collides with my other keymaps for fzflua gitfiles --> <leader>p
-- vim.keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk_inline<CR>", { desc = "Preview git hunk" })

-- Neogit / Diffview
vim.keymap.set("n", "<leader>gg", "<cmd>Neogit<CR>", { desc = "Neogit status" })
vim.keymap.set("n", "<leader>gd", "<cmd>DiffviewOpen<CR>", { desc = "Diffview open" })
vim.keymap.set("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", { desc = "Diffview file history" })
vim.keymap.set("n", "<leader>gH", "<cmd>DiffviewFileHistory<CR>", { desc = "Diffview repo history" })
vim.keymap.set("n", "<leader>gq", "<cmd>DiffviewClose<CR>", { desc = "Diffview close" })



