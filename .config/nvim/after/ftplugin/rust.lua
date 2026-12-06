-- ============================================================
-- after/ftplugin/rust.lua — Rust buffer overrides
-- Runs after the built-in ftplugin/rust.vim
-- ============================================================

-- The built-in rust.vim ftplugin sets buffer-local [[ ]] [] ][
-- motions (rust#Jump to prev/next brace). We reserve [[ / ]] for
-- the jump list (see lua/config/keymaps.lua), so remove them to
-- restore the global mappings.
for _, lhs in ipairs({ "[[", "]]", "[]", "][" }) do
  pcall(vim.keymap.del, "n", lhs, { buffer = true })
end
