# VSCode → LazyVim cheatsheet

Leader key is **Space**. After pressing Space (or `g`, `z`, etc.) just wait — **which-key**
pops up a menu of every next key, so you never have to memorize. `:help` is your friend.

## Files & navigation (the VSCode "Cmd+P / Cmd+Shift+F" stuff)

| VSCode | LazyVim |
| --- | --- |
| Cmd+P — open file | `<Space><Space>` (find files in project root) |
| Cmd+P in git repo | `<Space>ff` files · `<Space>fg` git files · `<Space>fr` recent |
| Cmd+Shift+F — search in all files | `<Space>/` or `<Space>sg` (live grep) |
| Search word under cursor | `<Space>sw` |
| Cmd+B — toggle sidebar | `<Space>e` (Snacks file explorer) |
| Reveal current file in sidebar | `<Space>e` (it focuses the open file) |
| Cmd+Shift+E — explorer focus | `<Space>e` |
| Expand / collapse folder | `l` or `Enter` to toggle · `h` to collapse · `Z` collapse all |
| Cmd+Shift+O — symbols in file | `<Space>ss` |
| Cmd+T — symbols in workspace | `<Space>sS` |
| Ctrl+Tab — switch buffer/tab | `<Space>,` (buffers) · `Shift+H` / `Shift+L` prev/next |
| Cmd+W — close tab | `<Space>bd` (close buffer) |
| Recent projects | `<Space>fp` (project.nvim) |

## Editing

| VSCode | LazyVim / Vim |
| --- | --- |
| Cmd+/ — toggle comment | `gcc` (line) · `gc` (visual selection) |
| Cmd+D — multi-cursor next | (Vim way) `*` then `cgn`, repeat with `.` — or use visual block `Ctrl+V` |
| Alt+↑/↓ — move line | `<Space>` no — use `Alt+j` / `Alt+k` (mini.move) |
| Cmd+Shift+K — delete line | `dd` |
| Cmd+Enter — line below | `o` (and `O` for above) |
| Rename symbol (F2) | `<Space>cr` |
| Quick fix / code action | `<Space>ca` |
| Format document | `<Space>cf` (also **auto-formats on save** via Prettier/ESLint) |
| Surround with quotes/tags | `gsa"` (add) · `gsd"` (delete) · `gsr"'` (replace) — mini.surround |
| Yank ring / paste history | `<Space>p` (yanky) |

## LSP — code intelligence

| VSCode | LazyVim |
| --- | --- |
| F12 — go to definition | `gd` |
| Go to references | `gr` |
| Go to implementation | `gI` |
| Go to type definition | `gy` |
| Peek hover docs | `K` |
| Signature help | `gK` or `Ctrl+K` in insert |
| F8 — next problem | `]d` (next diagnostic) · `[d` previous |
| Problems panel | `<Space>xx` (Trouble) · `<Space>xX` buffer only |
| Show all errors/warnings | `<Space>sd` (document) · `<Space>cs` symbols |

## Git (VSCode Source Control panel)

| VSCode | LazyVim |
| --- | --- |
| Source control panel | `<Space>gg` — **lazygit** (full TUI: stage/commit/push/branch/rebase) |
| Inline blame | `<Space>gb` |
| File history | `<Space>gf` |
| Hunk: stage / reset / preview | `<Space>ghs` / `<Space>ghr` / `<Space>ghp` |
| Next / prev change | `]h` / `[h` |

## Terminal & misc

| VSCode | LazyVim |
| --- | --- |
| Ctrl+` — toggle terminal | `Ctrl+/` (or `<Space>ft` for root-dir term) |
| Cmd+Shift+P — command palette | `<Space>` (which-key menu) · `:` for ex-commands |
| Settings | edit `~/.config/nvim/lua/config/options.lua` |
| Keybindings | `~/.config/nvim/lua/config/keymaps.lua` |
| Extensions | `:Lazy` (plugins) · `:Mason` (LSP/tools) · `:LazyExtras` (toggle bundles) |
| Zen / focus mode | `<Space>uz` |
| Toggle word wrap | `<Space>uw` |
| Notifications history | `<Space>sn` |

## When something breaks

- `:checkhealth` — diagnose everything
- `:LazyHealth` — plugin health
- `:Mason` — see/install language servers & formatters (press `i` to install)
- `:Lazy sync` — update/repair plugins
- `:LspInfo` — what LSP is attached to the current buffer

## Your installed language support

TypeScript/JSX (vtsls), Tailwind, ESLint, Prettier (format-on-save), JSON, YAML,
SQL, Dockerfile + docker-compose, Markdown, Git filetypes. Add more anytime with
`:LazyExtras` (e.g. `lang.python`, `dap.core` for debugging, `test.core` for tests).
