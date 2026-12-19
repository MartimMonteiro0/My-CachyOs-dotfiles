# nvim

A minimal, fast Neovim 0.12+ configuration built for **CachyOS + Niri + Noctalia**, featuring dynamic theming via `matugen.lua`, native LSP/Treesitter, and seamless `tmux` navigation.

- **Leader key:** `<Space>` (press `<Space>` and wait briefly for `which-key` hints)

## Requirements

- Neovim 0.12+
- `git`, `ripgrep`, `fd`, `make` (for `telescope-fzf-native`)
- `tree-sitter-cli` (for Treesitter parsers)
- `lazygit` (optional, for `<leader>gg`)
- A Nerd Font

## Installation


```bash
git clone <your-repo-url> ~/.config/nvim
nvim
```

`lazy.nvim` will automatically bootstrap and install all plugins on first launch.

## Structure

```text
~/.config/nvim/
├── init.lua
└── lua/
    ├── matugen.lua               # Dynamic base16 palette (managed by Noctalia)
    ├── config/
    │   ├── options.lua           # Core editor options
    │   ├── keybinds.lua          # Leader & base keymaps
    │   ├── terminal.lua          # Terminal escape & LazyGit split
    │   └── lazy.lua              # lazy.nvim bootstrap
    └── plugins/
        ├── colors.lua            # base16-nvim + matugen transparency + lualine
        ├── treesitter.lua        # Native Neovim 0.12 Treesitter highlighting
        ├── telescope.lua         # Fuzzy finder (fzf-native)
        ├── harpoon.lua           # Quick file bookmarking
        ├── tmux.lua              # vim-tmux-navigator
        ├── lsp.lua               # Mason + nvim-lspconfig + lazydev
        ├── format.lua            # conform.nvim (format on save)
        ├── completion.lua        # blink.cmp + friendly-snippets
        └── editor.lua            # nvim-tree, oil, git tools, mini.ai/surround, which-key, etc.
```

## Keybindings

### Core & Windows (`vim-tmux-navigator`)
| Key | Action |
|---|---|
| `Ctrl + h / j / k / l` | Navigate between Neovim splits and `tmux` panes |
| `Ctrl + \` | Jump to previous split / pane |
| `Ctrl + w` + `v` / `s` | Vertical / horizontal split (native) |
| `Ctrl + w` + `q` / `=` | Close / equalize splits |
| `<leader>cd` | Open Netrw |
| `Esc Esc` *(Terminal)* | Exit terminal mode |

### File Explorers (`nvim-tree` & `oil.nvim`)
| Key | Action |
|---|---|
| `<leader>e` | Toggle `nvim-tree` sidebar |
| `Enter` / `a` / `r` / `d` *(nvim-tree)* | Open / create / rename / delete |
| `-` | Open parent directory in `oil.nvim` (`:w` to apply) |

### Fuzzy Finder (`telescope.nvim`)
| Key | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fw` | Grep word under cursor |
| `<leader>fb` | List open buffers |
| `<leader>fd` | Workspace diagnostics |
| `<leader>fh` | Help tags |
| `Ctrl + v` / `Ctrl + x` *(Telescope)* | Open result in vertical / horizontal split |

### Bookmarks (`harpoon`)
| Key | Action |
|---|---|
| `<leader>a` | Add current file to Harpoon |
| `Ctrl + e` | Toggle Harpoon quick menu |
| `<leader>1` .. `<leader>4` | Jump to file 1–4 |
| `Ctrl + p` / `Ctrl + n` | Previous / next Harpoon file |
| `<leader>fl` | Open Harpoon list in Telescope |

### LSP (`nvim-lspconfig` & `mason.nvim`)
| Key | Action |
|---|---|
| `K` | Hover documentation |
| `gd` / `gD` | Go to definition / declaration |
| `gi` / `go` | Go to implementation / type definition |
| `gr` | Find references |
| `gs` | Signature help |
| `gl` | Show line diagnostics |
| `F2` / `<leader>rn` | Rename symbol |
| `<leader>ca` | Code actions |

### Completion & Formatting (`blink.cmp` & `conform.nvim`)
| Key | Action |
|---|---|
| `Tab` / `Shift + Tab` *(Insert)* | Next / previous completion item or snippet jump |
| `Enter` *(Insert)* | Confirm completion |
| `Ctrl + Space` *(Insert)* | Trigger completion menu |
| `<leader>fm` | Format file or selection (also runs automatically on `:w`) |

### Git & Undo (`gitsigns`, `diffview`, `vim-fugitive`, `lazygit`, `undotree`)
| Key | Action |
|---|---|
| `<leader>gg` | Toggle LazyGit in a right split |
| `<leader>gd` | Toggle Diffview |
| `<leader>gh` | Current file commit history (Diffview) |
| `<leader>gs` | Git status (`vim-fugitive`) |
| `<leader>gp` / `<leader>gr` / `<leader>gb` | Preview hunk / reset hunk / blame line (`gitsigns`) |
| `]c` / `[c` | Next / previous Git hunk |
| `<leader>u` | Toggle Undotree |

### Text Objects & Surround (`mini.ai` & `mini.surround`)
| Key | Action |
|---|---|
| `cia` / `daa` | Change / delete function argument |
| `cin(` / `cil"` | Change inside next `(...)` / last `"..."` |
| `saiw"` | Surround word with `"` |
| `sd"` | Delete surrounding `"` |
| `sr"'` | Replace surrounding `"` with `'` |

## Maintenance

- `:Lazy` — Update (`U`) or clean (`X`) plugins
- `:Mason` — Install (`i`) or remove (`X`) LSP servers and formatters
- `:ConformInfo` — Inspect active formatters for the current buffer
- `:TSUpdate` / `:TSInstall <lang>` — Update or install Treesitter parsers
