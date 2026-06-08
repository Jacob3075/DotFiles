-- ============================================================
-- plugins/sessions.lua — Session persistence
-- persistence.nvim — saves/restores buffer layout per project directory
--
-- Replaces IntelliJ's automatic project state restoration.
-- Sessions are keyed by the cwd, so switching directories gives
-- you the right buffers back automatically.
-- ============================================================

return {
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts  = {
      -- Save these vim options as part of the session
      options = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp" },
    },
    keys = {
      -- Restore session for current directory (mirrors <leader>~ RecentProjectListGroup)
      {
        "<leader>~",
        function() require("persistence").load() end,
        desc = "Session: restore for cwd",
      },
      -- Pick a session from list (mirrors <leader>_ OpenProjectWindow)
      {
        "<leader>_",
        function() require("persistence").select() end,
        desc = "Session: select from list",
      },
      -- Restore last session regardless of cwd
      {
        "<leader>sl",
        function() require("persistence").load({ last = true }) end,
        desc = "Session: restore last",
      },
      -- Stop saving the current session (useful before closing intentionally)
      {
        "<leader>sd",
        function() require("persistence").stop() end,
        desc = "Session: stop saving",
      },
    },
  },
}
