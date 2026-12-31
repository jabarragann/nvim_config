-- LaTeX: forward/backward search, table of contents, motions, text objects and surrounds.
-- Compile with the project's own compile.sh (needs -synctex=1), not with \ll.
-- Highlighting comes from VimTeX: treesitter skips latex in after/plugin/treesitter.lua
return {
    "lervag/vimtex",
    lazy = false, -- backward search needs :VimtexInverseSearch at startup
    init = function()
        vim.g.vimtex_view_method = vim.fn.has("mac") == 1 and "skim" or "zathura"
        -- In tex buffers, win over the global ac/ic, ]]/[[ and ]m/[m mappings
        vim.g.vimtex_mappings_override_existing = 1
        vim.g.vimtex_compiler_latexmk = {
            -- Find the PDF in pdf/ next to compile.sh, else next to the .tex file
            out_dir = function(info)
                local root = vim.fs.root(info.root, "compile.sh")
                return root and (root .. "/pdf") or ""
            end,
        }
    end,
}
