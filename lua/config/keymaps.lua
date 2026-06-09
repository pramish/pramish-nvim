-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

-- ─────────────────────────────────────────────────────────────────────────
-- VSCode-style Cmd shortcuts.
-- Ghostty forwards each Cmd combo as a <D-…> key (see ~/.config/ghostty/config).
-- These maps route them to the equivalent LazyVim/Neovim action.
-- Harmless in terminals that don't send <D-…> (the maps just never fire).
-- ─────────────────────────────────────────────────────────────────────────

local map = vim.keymap.set

local function feed(keys)
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(keys, true, false, true), "m", false)
end

-- Run a leader command from any mode (drop to normal first so the leader key works).
local function leader(seq)
  return function()
    feed("<Esc>")
    feed(" " .. seq)
  end
end

local function set(lhs_list, modes, rhs, desc)
  for _, lhs in ipairs(lhs_list) do
    map(modes, lhs, rhs, { desc = desc, silent = true, noremap = true })
  end
end

-- Cmd+P — Quick Open (find files)
set({ "<D-p>" }, { "n", "i", "v" }, leader("ff"), "Quick Open (files)")

-- Cmd+Shift+P — Command palette (Ex command line)
set({ "<D-S-p>", "<D-P>" }, { "n", "i", "v" }, function()
  feed("<Esc>")
  feed(":")
end, "Command Palette")

-- Cmd+Shift+F — Search across files (live grep)
set({ "<D-S-f>", "<D-F>" }, { "n", "i", "v" }, leader("/"), "Search in Files")

-- Cmd+B / Cmd+Shift+E — Toggle file explorer
set({ "<D-b>" }, { "n", "i", "v" }, leader("e"), "Toggle Explorer")
set({ "<D-S-e>", "<D-E>" }, { "n", "i", "v" }, leader("e"), "Focus Explorer")

-- Cmd+Shift+O — Go to symbol in file
set({ "<D-S-o>", "<D-O>" }, { "n", "i", "v" }, leader("ss"), "Go to Symbol")

-- Cmd+/ — Toggle comment
set({ "<D-/>" }, { "n" }, "gcc", "Toggle Comment")
set({ "<D-/>" }, { "v" }, "gc", "Toggle Comment")
set({ "<D-/>" }, { "i" }, function()
  feed("<Esc>gccgi")
end, "Toggle Comment")

-- Cmd+S — Save
set({ "<D-s>" }, { "n", "i", "v" }, "<cmd>w<cr>", "Save File")

-- Cmd+W — Close current buffer
set({ "<D-w>" }, { "n", "i" }, function()
  local ok, snacks = pcall(require, "snacks")
  if ok then
    snacks.bufdelete()
  else
    vim.cmd("bdelete")
  end
end, "Close Buffer")

-- Cmd+F — Find in current file
set({ "<D-f>" }, { "n" }, "/", "Find in File")
set({ "<D-f>" }, { "i" }, function()
  feed("<Esc>/")
end, "Find in File")

-- Cmd+Z / Cmd+Shift+Z — Undo / Redo
set({ "<D-z>" }, { "n" }, "u", "Undo")
set({ "<D-z>" }, { "i" }, "<C-o>u", "Undo")
set({ "<D-S-z>", "<D-Z>" }, { "n" }, "<C-r>", "Redo")
set({ "<D-S-z>", "<D-Z>" }, { "i" }, "<C-o><C-r>", "Redo")

-- Cmd+A — Select all
set({ "<D-a>" }, { "n" }, "ggVG", "Select All")
set({ "<D-a>" }, { "i" }, "<Esc>ggVG", "Select All")

-- Cmd+] / Cmd+[ — Indent / Outdent
set({ "<D-]>" }, { "n" }, ">>", "Indent")
set({ "<D-]>" }, { "v" }, ">gv", "Indent")
set({ "<D-]>" }, { "i" }, "<C-t>", "Indent")
set({ "<D-[>" }, { "n" }, "<<", "Outdent")
set({ "<D-[>" }, { "v" }, "<gv", "Outdent")
set({ "<D-[>" }, { "i" }, "<C-d>", "Outdent")

-- Cmd+\ — Split editor vertically
set({ "<D-\\>" }, { "n", "i", "v" }, "<cmd>vsplit<cr>", "Split Editor")
