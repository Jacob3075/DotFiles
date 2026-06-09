-- ============================================================
-- plugins/git.lua — VCS / Git
-- gitsigns (change markers, blame) · neogit (UI) · diffview (diffs)
--
-- Keybindings mirror the <leader>v* VCS group from IdeaVim config.
-- ============================================================

return {

  -- ── gitsigns ───────────────────────────────────────────────
  -- Replaces: VcsShowPrevChangeMarker, VcsShowNextChangeMarker,
  --           Annotate (blame), VcsShowCurrentChangeMarker, RollbackChangedLines
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    init  = function()
      require("config.utils").add_wk_group("<leader>v", "VCS / Git")
    end,
    opts  = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
        untracked    = { text = "▎" },
      },
      current_line_blame = false, -- toggle with <leader>va
      on_attach = function(buf)
        local gs = package.loaded.gitsigns
        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = buf, desc = desc })
        end

        -- ── Hunk navigation (mirrors [c / ]c from IdeaVim) ───
        map("n", "]c", function()
          if vim.wo.diff then return "]c" end
          vim.schedule(function() gs.next_hunk({ target = 'all' }) end)
          return "<Ignore>"
        end, "Next change marker")

        map("n", "[c", function()
          if vim.wo.diff then return "[c" end
          vim.schedule(function() gs.prev_hunk({ target = 'all' }) end)
          return "<Ignore>"
        end, "Prev change marker")

        -- ── VCS actions (mirrors <leader>v* from IdeaVim) ────
        map("n", "<leader>vd", gs.preview_hunk, "VCS: show current change marker")
        map("n", "<leader>va", gs.toggle_current_line_blame, "VCS: annotate (blame toggle)")
        map({ "n", "v" }, "<leader>vr", "<cmd>Gitsigns reset_hunk<cr>", "VCS: rollback changed lines")
        map("n", "<leader>vD", function() gs.diffthis("master") end, "VCS: compare last version")
        map("n", "<leader>vs", gs.stage_hunk, "VCS: stage hunk")
        map("n", "<leader>vu", gs.undo_stage_hunk, "VCS: unstage hunk")
        map("n", "<leader>vS", gs.stage_buffer, "VCS: stage buffer")

        -- ── Text object: operate on a hunk ───────────────────
        map({ "o", "x" }, "ih", "<cmd>Gitsigns select_hunk<cr>", "Select hunk")
      end,
    },
  },

  -- ── Neogit ─────────────────────────────────────────────────
  -- Replaces: Vcs.Show.Local.Changes, Vcs.Push, Vcs.Show.Log,
  --           Vcs.QuickListPopupAction (VCS menu)
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
      "nvim-telescope/telescope.nvim",
    },
    keys = {
      { "<leader>vc", "<cmd>Neogit kind=split<cr>", desc = "VCS: local changes" },
      { "<leader>vm", "<cmd>Neogit<cr>",            desc = "VCS: menu" },
      { "<leader>vl", "<cmd>Neogit log<cr>",        desc = "VCS: log" },
      { "<leader>vp", "<cmd>Neogit push<cr>",       desc = "VCS: push" },
    },
    opts = {
      integrations = {
        telescope = true,
        diffview  = true,
      },
      signs = {
        hunk    = { "", "" },
        item    = { ">", "v" },
        section = { ">", "v" },
      },
    },
  },

  -- ── Diffview ───────────────────────────────────────────────
  -- Replaces: Compare.LastVersion, Vcs.ShowTabbedFileHistory
  {
    "sindrets/diffview.nvim",
    cmd  = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      -- <leader>vD already mapped via gitsigns diffthis for single-file diff
      -- Use these for full repo / file history views
      { "<leader>sH", "<cmd>DiffviewFileHistory %<cr>", desc = "Show file history" },
      { "<leader>sh", "<cmd>DiffviewFileHistory %<cr>", desc = "Show file history" },
      { "<leader>vf", "<cmd>DiffviewFileHistory<cr>",   desc = "VCS: full repo history" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = {
        default = { layout = "diff2_horizontal" },
      },
    },
  },

}
