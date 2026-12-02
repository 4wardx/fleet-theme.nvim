# fleet-theme.nvim

A **Fleet** theme for Neovim.

JetBrains [Fleet](https://www.jetbrains.com/fleet/) may be gone, but its clean, modern colour scheme lives on. This plugin ports Fleet Dark and Fleet Light to Neovim, based on [Fleet Themes for Zed](https://github.com/skarline/zed-fleet-themes).

## Features

- Fleet Dark and Fleet Light variants
- Tree-sitter and LSP semantic highlighting
- Diagnostics, diffs and terminal ANSI colours
- Optional transparency and per-group overrides
- Lualine themes included
- Works without any plugins; plugin integrations load automatically when detected

## Requirements

- Neovim 0.9 or newer (0.10+ recommended)
- A terminal with true colour support

## Installation

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "4wardx/fleet-theme.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("fleet").setup()
    vim.cmd.colorscheme("fleet")
  end,
}
```

## Usage

```vim
:colorscheme fleet-dark
:colorscheme fleet-light
:colorscheme fleet
```

`:colorscheme fleet` follows `'background'`, so it loads Fleet Light when `background=light` and Fleet Dark otherwise.

From Lua:

```lua
require("fleet").load("light")
```

Use `:checkhealth fleet` to inspect the active variant, `'termguicolors'` and the detected plugin integrations.

## Configuration

```lua
require("fleet").setup({
  -- Force a variant, or leave nil to follow 'background'.
  variant = nil,

  -- Keep the terminal background; floats and status lines stay opaque.
  transparent = false,

  -- Set Neovim's :terminal ANSI colours from the Fleet palette.
  terminal_colors = true,

  -- Fleet itself uses upright comments.
  italic_comments = false,

  -- Extend or override any highlight group.
  overrides = {
    Normal = { bg = "#000000" },
    Comment = { fg = "#7f848e" },
    ["@keyword"] = { italic = true },
  },

  -- Mutate the highlight table before `overrides` are applied.
  on_highlights = function(highlights, palette) end,

  plugins = {
    -- Generate every integration regardless of what is installed.
    all = false,

    -- Detect installed plugins through lazy.nvim.
    auto = true,

    -- Force individual integrations on or off.
    blink = true,
    telescope = false,
  },
})
```

`overrides` values may be a highlight table or a highlight group name to link to, for example `overrides = { CursorLineNr = "Title" }`.

## Integrations

Plugin UIs inherit the standard Neovim groups. The following plugins also have dedicated highlight groups and load automatically when detected:

| Plugin                  | Coverage                                 |
| ----------------------- | ---------------------------------------- |
| bufferline.nvim         | buffer and tab bar                       |
| blink.cmp               | completion menu, kinds and documentation |
| nvim-cmp                | completion menu and kinds                |
| fzf-lua                 | picker, preview and matches              |
| flash.nvim              | jump labels, matches and backdrop        |
| gitsigns.nvim           | signs, inline diffs and blame            |
| grug-far.nvim           | search/replace UI and diff indicators    |
| lazy.nvim               | plugin manager UI                        |
| neo-tree.nvim           | file tree, git status and floats         |
| nvim-tree.lua           | file tree                                |
| telescope.nvim          | picker, preview and results              |
| render-markdown.nvim    | headings, code blocks, lists and tables  |
| which-key.nvim          | keymap popup                             |
| yanky.nvim              | yank/put highlights                      |
| treesitter-context      | sticky context window                    |
| vim-illuminate          | reference highlighting                   |
| indent-blankline.nvim   | indent guides and scope                  |
| rainbow-delimiters.nvim | delimiter colours                        |
| nvim-dap / nvim-dap-ui  | debugging UI                             |

Lualine themes are included as `fleet-dark` and `fleet-light`:

```lua
require("lualine").setup({ options = { theme = "auto" } })
```

## Credits

- Theme design: [JetBrains Fleet](https://www.jetbrains.com/fleet/)
- Zed port: [skarline/zed-fleet-themes](https://github.com/skarline/zed-fleet-themes) by Lihuen Molina (@skarline)

## License

MIT © Chen Yi
