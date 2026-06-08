-- ============================================================
-- plugins/navigation.lua — Jump navigation
-- flash.nvim (AceJump replacement) · harpoon2 (file pinning)
-- ============================================================

return {

  -- ── flash.nvim ─────────────────────────────────────────────
  -- Replaces IdeaVim AceJump plugin
  -- Type a label character to jump to any visible position
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts  = {
      -- Don't override the native f/t/F/T char motions in operator-pending mode
      -- so that df( and similar still work as expected.
      modes = {
        char = { enabled = false },
      },
      label = {
        uppercase = false,
        -- Prefer labels close to the cursor
        distance  = true,
      },
    },
    keys = {
      -- 'f' in normal/visual mode → flash jump (mirrors IdeaVim 'f' = AceAction)
      -- Note: this overrides native f{char} in n/x modes.
      -- For native f{char} in operator-pending: df( still works (char mode disabled above).
      {
        "f",
        mode = { "n", "x" },
        function() require("flash").jump() end,
        desc = "Flash jump",
      },
      -- Keep <leader>af as the explicit alias (mirrors IdeaVim <leader>af)
      {
        "<leader>af",
        mode = { "n", "x", "o" },
        function() require("flash").jump() end,
        desc = "Flash jump",
      },
      -- Reverse direction (mirrors <leader>aF AceReverseAction)
      {
        "<leader>aF",
        mode = { "n", "x", "o" },
        function() require("flash").jump({ search = { forward = false, wrap = false } }) end,
        desc = "Flash jump (reverse)",
      },
      -- Treesitter-aware jump — select syntax nodes (mirrors <leader>at AceTargetAction)
      {
        "<leader>at",
        mode = { "n", "x", "o" },
        function() require("flash").treesitter() end,
        desc = "Flash treesitter node",
      },
      -- Jump to line starts (mirrors <leader>al AceLineStartsAction)
      {
        "<leader>al",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump({
            search  = { mode = "search" },
            highlight = { label = { after = { 0, 0 } } },
            pattern = "^",
          })
        end,
        desc = "Flash line starts",
      },
      -- Line indent jump (mirrors <leader>ai AceLineIndentsAction)
      {
        "<leader>ai",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump({
            search  = { mode = "search" },
            highlight = { label = { after = { 0, 0 } } },
            pattern = "^%s*%S",
          })
        end,
        desc = "Flash line indents",
      },
    },
  },

  -- ── Harpoon 2 ──────────────────────────────────────────────
  -- Direct port of harpoonIJ from your IdeaVim config.
  -- Keybindings intentionally match your ;;g / ;;f / ;;d / ;;s / ;;a layout.
  {
    "ThePrimeagen/harpoon",
    branch       = "harpoon2",
    dependencies = "nvim-lua/plenary.nvim",
    config = function()
      local harpoon = require("harpoon")
      harpoon:setup({
        settings = {
          save_on_toggle = true,
          sync_on_ui_close = true,
        },
      })

      -- ── Harpoon menu & add (mirrors ;hh / ;hs / ;ha) ───────
      vim.keymap.set("n", ";hh", function()
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end, { desc = "Harpoon: menu" })

      vim.keymap.set("n", ";hs", function()
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end, { desc = "Harpoon: show" })

      vim.keymap.set("n", ";ha", function()
        harpoon:list():add()
        vim.notify("Harpoon: file added", vim.log.levels.INFO)
      end, { desc = "Harpoon: add file" })

      -- ── Quick-jump slots (mirrors ;;g/f/d/s/a from IdeaVim) ─
      vim.keymap.set("n", ";;g", function() harpoon:list():select(1) end, { desc = "Harpoon: slot 1" })
      vim.keymap.set("n", ";;f", function() harpoon:list():select(2) end, { desc = "Harpoon: slot 2" })
      vim.keymap.set("n", ";;d", function() harpoon:list():select(3) end, { desc = "Harpoon: slot 3" })
      vim.keymap.set("n", ";;s", function() harpoon:list():select(4) end, { desc = "Harpoon: slot 4" })
      vim.keymap.set("n", ";;a", function() harpoon:list():select(5) end, { desc = "Harpoon: slot 5" })

      -- ── Prev/next in list ───────────────────────────────────
      vim.keymap.set("n", ";hp", function() harpoon:list():prev() end, { desc = "Harpoon: prev" })
      vim.keymap.set("n", ";hn", function() harpoon:list():next() end, { desc = "Harpoon: next" })
    end,
  },

}
