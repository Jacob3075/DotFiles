-- 1. Safely load the art from your config folder
local status_ok, dashboard_themes = pcall(require, "config.dashboard_art")

-- Fallback default in case there is ever a typo in your art file
if not status_ok then
  dashboard_themes = { { art = { " Neovim " }, text = "Welcome back!" } }
end

-- 2. Pick a random index on startup
math.randomseed(os.time())
local chosen_theme = dashboard_themes[math.random(#dashboard_themes)]

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    dashboard = {
      enabled = true,
      sections = {
        {
          text = type(chosen_theme.art) == "table" and table.concat(chosen_theme.art, "\n") or chosen_theme.art,
          hl = "SnacksDashboardHeader"
        },

        -- 2. The Custom Text/Quote (Rendered right beneath the art)
        { text = chosen_theme.text, hl = "SnacksDashboardDesc", padding = 1 },

        -- 3. The Navigation Keys & Startup Metric
        { section = "keys",         gap = 1,                    padding = 1 },
        { section = "startup" }, },
      preset = {
        pick = "telescope",
        keys = {
          { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('recent')" },
          { icon = "󰒲 ", key = "l", desc = "Lazy Package Manager", action = ":Lazy" },
          { icon = " ", key = "q", desc = "Quit Neovim", action = ":qa" },
        },
      },
    },
  },
}
