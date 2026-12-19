# tmux

A minimal, **zero-plugin** `tmux` configuration with Vim-like keybindings, seamless Neovim navigation (`vim-tmux-navigator`), a custom `tmux-sessionizer` popup, and dynamic terminal theming (automatically inherits your Noctalia / `matugen` ANSI palette).

- **Prefix key:** `Ctrl + a`

## Requirements

- `tmux`
- `fzf` (for `tmux-sessionizer`)

## Installation

```bash
# Arch / CachyOS
sudo pacman -S tmux fzf
```

Symlink the configuration and the sessionizer script:

```bash
mkdir -p ~/.config/tmux ~/.local/bin
ln -sf /path/to/repo/tmux.conf ~/.config/tmux/tmux.conf
ln -sf /path/to/repo/tmux-sessionizer ~/.local/bin/tmux-sessionizer
chmod +x ~/.local/bin/tmux-sessionizer
```

Make sure `~/.local/bin` is in your `$PATH`, then reload inside `tmux` with `Prefix + r` (or run `tmux source-file ~/.config/tmux/tmux.conf`).

## Highlights

- **Zero plugins (no TPM):** Pure `tmux.conf` using native options only.
- **Dynamic colors & transparency:** Uses `bg=default` and terminal ANSI color names so the status bar, pane borders, and rounded popups automatically follow Noctalia / `matugen` theme updates.
- **Neovim-ready:** 24-bit True Color (`RGB`), `escape-time 0`, `focus-events on`, and native `vim-tmux-navigator` integration.
- **1-based indexing:** Windows and panes start at `1` and renumber automatically when closed.

## Keybindings

### General & Sessions
| Key | Action |
|---|---|
| `Ctrl + a` | Prefix |
| `Prefix + r` | Reload `~/.config/tmux/tmux.conf` |
| `Prefix + f` | Open `tmux-sessionizer` floating popup |
| `Prefix + w` | Interactive session & window tree (built-in) |
| `Prefix + d` | Detach from current session |
| `Prefix + Ctrl + l` | Clear terminal screen |

### Panes & Splits
| Key | Action |
|---|---|
| `Prefix + v` | Split vertically (side by side, current path) |
| `Prefix + s` | Split horizontally (below, current path) |
| `Ctrl + h / j / k / l` | Navigate between `tmux` panes and Neovim splits (`vim-tmux-navigator`) |
| `Alt + h / j / k / l` | Switch panes (no prefix) |
| `Prefix + h / j / k / l` | Switch panes |
| `Prefix + z` | Toggle pane zoom (fullscreen) |
| `Prefix + x` | Close current pane |

### Windows
| Key | Action |
|---|---|
| `Prefix + c` | New window |
| `Alt + 1` .. `Alt + 9` | Jump directly to window 1–9 |
| `Shift + Left / Right` | Previous / next window |

### Copy Mode (`vi`)
| Key | Action |
|---|---|
| `Prefix + [` | Enter copy mode |
| `v` | Begin selection |
| `Ctrl + v` | Toggle rectangle (block) selection |
| `y` | Yank selection to system clipboard |
