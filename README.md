# 💤 nvim — a VSCode-flavoured LazyVim config

My personal [LazyVim](https://github.com/LazyVim/LazyVim) setup, tuned so that
Neovim feels like VSCode in the terminal: the familiar `Cmd+P`, `Cmd+B`,
`Cmd+/`, `Cmd+S` shortcuts all work (forwarded from [Ghostty](https://ghostty.org)),
on top of LazyVim's batteries-included defaults.

It's built for full-stack TypeScript work — TS/JSX, Tailwind, ESLint, Prettier
(format-on-save), SQL, Docker, JSON/YAML and Markdown are wired up out of the box.

> New to the keybindings? See **[CHEATSHEET.md](./CHEATSHEET.md)** — a VSCode → LazyVim
> translation table for every common action.

## ✨ Highlights

- **VSCode muscle memory** — `Cmd+P` (find files), `Cmd+Shift+F` (search),
  `Cmd+B` (toggle explorer), `Cmd+/` (comment), `Cmd+S`, `Cmd+W`, `Cmd+Z`,
  `Cmd+A`, `Cmd+]`/`[` (indent) and more, mapped to the matching Neovim action.
- **Snacks file explorer** — `<Space>e`; `l`/`Enter` to expand a folder, `h` to collapse.
- **Format-on-save** via Prettier + ESLint.
- **Monorepo-aware roots** — `.git` is the primary root marker, so `find-files`
  and the explorer always anchor to the repo top, not a nested package.
- **Reproducible installs** — plugin versions are pinned in `lazy-lock.json`.
- **TokyoNight (Night)** colorscheme, matched in the Ghostty config.

## 📦 Prerequisites

Install these before first launch:

| Tool | Why |
| --- | --- |
| **Neovim ≥ 0.10** | the editor |
| **git** | plugin manager + version control |
| **ripgrep** (`rg`) & **fd** | file/text search (Telescope/Snacks pickers) |
| **A C compiler** (gcc/clang) | builds Treesitter parsers on first run |
| **Node.js** | TypeScript / ESLint / Prettier language servers |
| **lazygit** | the `<Space>gg` git UI |
| **A Nerd Font** | icons in the UI (set it as your terminal font) |

On macOS with Homebrew:

```bash
brew install neovim git ripgrep fd node lazygit
brew install --cask font-jetbrains-mono-nerd-font   # or any Nerd Font you like
```

## 🚀 Installation

> ⚠️ This **replaces** your Neovim config. Back up anything you want to keep first.

```bash
# 1. Back up any existing config & state
mv ~/.config/nvim{,.bak} 2>/dev/null
mv ~/.local/share/nvim{,.bak} 2>/dev/null
mv ~/.local/state/nvim{,.bak} 2>/dev/null
mv ~/.cache/nvim{,.bak} 2>/dev/null

# 2. Clone this repo into place
git clone https://github.com/pramish/pramish-nvim ~/.config/nvim

# 3. Launch — Lazy installs everything on first start
nvim
```

First launch needs an internet connection and the C compiler so Lazy, Mason
(language servers) and Treesitter can finish installing. Run `:checkhealth`
afterwards to confirm everything is green.

## ⌨️ The `Cmd+…` shortcut layer (optional, Ghostty)

The VSCode-style `Cmd` shortcuts only work when the terminal forwards `Cmd`
keys to Neovim. This config pairs with [Ghostty](https://ghostty.org): Ghostty
sends each `Cmd` combo as a Kitty-protocol "super" sequence, and Neovim decodes
it as a `<D-…>` key (see [`lua/config/keymaps.lua`](./lua/config/keymaps.lua)).

To get the `Cmd` layer, copy the matching Ghostty config from
[`docs/ghostty-config`](./docs/ghostty-config) into `~/.config/ghostty/config`.

Everything still works without it — you just fall back to the standard
`<Space>`-leader keybindings (which-key shows them as you type). If you use a
different terminal (iTerm2, Kitty, WezTerm, Alacritty), the plain Vim/leader
keys all work; only the `Cmd` combos depend on Ghostty.

## 🗂️ Structure

```
.
├── init.lua                  # bootstraps lazy.nvim
├── lua/
│   ├── config/
│   │   ├── lazy.lua          # plugin manager setup
│   │   ├── options.lua       # editor options (monorepo root detection)
│   │   ├── keymaps.lua       # VSCode-style Cmd shortcuts
│   │   └── autocmds.lua
│   └── plugins/
│       └── colorscheme.lua   # TokyoNight
├── lazyvim.json              # enabled LazyExtras (langs, formatting, git, …)
├── lazy-lock.json            # pinned plugin versions
├── CHEATSHEET.md             # VSCode → LazyVim keybinding map
└── docs/ghostty-config       # Ghostty config for the Cmd shortcut layer
```

Add language support or tooling anytime with `:LazyExtras`; manage plugins with
`:Lazy` and language servers with `:Mason`.

## 🙏 Credits

Built on [LazyVim](https://github.com/LazyVim/LazyVim) by
[@folke](https://github.com/folke). Theme: [TokyoNight](https://github.com/folke/tokyonight.nvim).
