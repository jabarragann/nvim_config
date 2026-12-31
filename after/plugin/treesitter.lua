-- nvim-treesitter `main` branch setup (Neovim 0.12+).
-- The old `require('nvim-treesitter.configs').setup{}` API no longer exists:
-- parsers are installed explicitly and highlighting/indent are enabled per
-- buffer with a FileType autocmd.
local ts = require("nvim-treesitter")

-- Parsers that must always be installed (no-op if already installed, async)
ts.install({ "lua", "vim", "vimdoc", "query", "c",
             "markdown", "markdown_inline", "html",
             "bash", "cpp", "python", "json"})

local available = {}
for _, lang in ipairs(ts.get_available()) do
  available[lang] = true
end

vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)
    if not lang or not available[lang] then
      return
    end
    -- VimTeX does the highlighting: its math text objects need its own syntax
    if lang == "latex" then
      return
    end

    local function enable()
      -- Highlighting
      if not pcall(vim.treesitter.start, args.buf, lang) then
        return
      end
      -- Indentation  (old note: RUINS PYTHON INDENTATION)
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      -- Folding (uses the folds.scm queries shipped by nvim-treesitter)
      vim.wo[0][0].foldmethod = "expr"
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo[0][0].foldlevel = 99 -- start with all folds open
    end

    if vim.list_contains(ts.get_installed("parsers"), lang) then
      enable()
    else
      ts.install({ lang }):await(function()
        if vim.api.nvim_buf_is_valid(args.buf) then
          enable()
        end
      end)
    end
  end,
})
