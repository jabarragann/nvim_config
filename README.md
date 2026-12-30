# Juan NVIM config

<!--toc:start-->
- [Juan NVIM config](#juan-nvim-config)
  - [Latest setup](#latest-setup)
  - [Plugin notes:](#plugin-notes)
  - [Additional tests](#additional-tests)
  - [nvim native commands](#nvim-native-commands)
    - [Folds](#folds)
  - [TODO:](#todo)
    - [Enhance surrounds-management:](#enhance-surrounds-management)
    - [Treesitter functionalities](#treesitter-functionalities)
    - [Breadcrumb nav](#breadcrumb-nav)
<!--toc:end-->


## Latest setup

* tree-sitter-cli: 0.27.3
* Kitty version:
* NVIM version: 0.12.7
* Operating systems:
    * Ubuntu 24.04
    * Mac M5

Current setup requires 0.12.x. 

## Plugin notes:

* Kitty-scrollback.nvim: 
    * Version 8.0.0: Remove support for Kitty <0.43.0
    * Version 7.0.0: Remove support of Nvim <0.10.0

## Additional tests
* Tested with NVIM 0.11.5 in Ubuntu 24.04
* Tested with NVIM 0.11.5 in Ubuntu 22.04

## nvim native commands

### Folds

Fold logic are powered by nvim-treesitter queries
| Key         | Action                           |
|-------------|----------------------------------|
| `za`        | toggle the fold under the cursor |
| `zc` / `zo` | close / open the fold            |
| `zM` / `zR` | close / open all folds           |
| `zj` / `zk` | move to the next / previous fold |


## TODO:
* Test Neovim buildin package manager.

### Enhance surrounds-management:
* Better support markdown bold **Hello** 
* Better support for latex surroundings.  \change{\textbf{Temporal head:}}

### Treesitter functionalities

1. Learn about treesitter-textobjects - https://github.com/nvim-treesitter/nvim-treesitter-textobjects
2. Learn about treesitter-configuration
3. Learn about treesitter-folds

### Breadcrumb nav

1. Learn about navbuddy - LSP based breadcrumb

