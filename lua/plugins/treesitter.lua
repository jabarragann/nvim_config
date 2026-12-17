-- Pinned to a commit on the `main` branch (2026-12-12), tested with Neovim 0.12.7.
-- `main` requires Neovim 0.12+ (setup lives in after/plugin/treesitter.lua).
-- Version v0.10.0 is the last stable release for neovim < 0.11.x

return {
    'nvim-treesitter/nvim-treesitter', commit = '194492ac65136f5ad94e1815624cc8c2c59851c1',
    build = ":TSUpdate"
}
