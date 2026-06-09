-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Monorepo root detection.
-- LazyVim's default ({ "lsp", { ".git", "lua" }, "cwd" }) checks "lsp" first, so opening a
-- file inside e.g. apps/playground (which has its own package.json/tsconfig) makes the TS
-- language server report that subdir as the project root — neo-tree/find-files then only show
-- that one app. Put the .git marker first so the repo root (the monorepo top) always wins.
vim.g.root_spec = { { ".git", "lua" }, "lsp", "cwd" }
