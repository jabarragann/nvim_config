-- Additional Notes --
-- Vim offers two wrapping modes: 'soft' and 'hard'. Soft wrapping (enabled by
-- 'wrap') visually wraps lines without inserting actual newline characters,
-- while hard wrapping (enabled by 'textwidth') inserts newline characters at 
-- a specified column.
--
-- Useful commands:
-- gqap - Reflow the current paragraph according to 'textwidth' and 
-- 'formatoptions' in text documents. (NOT working with comments)
--
--
-- Run command on demand
-- :WordProcessor
-- or: lua require("juan_config.word_processor").setup_word_processor()



local M = {}

function M.setup_word_processor()
    local opt = vim.opt_local

    -- Text layout
    opt.wrap = true           -- Wrap text
    opt.linebreak = true      -- Wrap on word boundaries
    opt.breakindent = true    -- Preserve indentation on wrapped lines
    -- opt.textwidth = 80        -- Soft writing target
    opt.colorcolumn = "80"    -- Visual guide

    -- Spell checking
    opt.spell = true
    opt.spelllang = "en_us"

    -- Better paragraph navigation
    vim.keymap.set("n", "<Down>", "gj", { buffer = true })
    vim.keymap.set("n", "<Up>", "gk", { buffer = true })
    vim.keymap.set("n", "j", "gj", { buffer = true })
    vim.keymap.set("n", "k", "gk", { buffer = true })

    -- Optional writing conveniences
    -- opt.conceallevel = 2      -- Better markdown rendering
    -- opt.formatoptions:append("t") -- Enable auto line wrapping when typing
    -- opt.formatoptions:remove("c") -- Don't auto-wrap comments

    -- Disable Copilot for writing buffers
    -- Global disable for all buffers 
    -- vim.cmd("Copilot disable")

    -- Buffer-local disable
    vim.b.copilot_enabled = false

    -- Disable relative number
    opt.relativenumber = false
end

function M.disable_word_processor()
    -- Reset local option values to their global values
    vim.cmd("setlocal wrap< linebreak< breakindent< colorcolumn< spell< spelllang< relativenumber<")

    -- Remove buffer-local keymaps (pcall in case they were never set)
    for _, key in ipairs({ "<Down>", "<Up>", "j", "k" }) do
        pcall(vim.keymap.del, "n", key, { buffer = 0 })
    end

    -- Re-enable Copilot for this buffer
    vim.b.copilot_enabled = nil
end

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "markdown", "text" },
    callback = M.setup_word_processor,
})

vim.api.nvim_create_user_command("WordProcessor", M.setup_word_processor, {})
vim.api.nvim_create_user_command("DisableWordProcessor", M.disable_word_processor, {})


return M
