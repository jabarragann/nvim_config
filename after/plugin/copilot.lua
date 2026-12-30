-- Accept Copilot suggestions word by word (<Tab> still accepts the whole suggestion)
vim.keymap.set("i", "<C-l>", "<Plug>(copilot-accept-word)", { desc = "Copilot accept word" })
