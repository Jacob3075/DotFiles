-- 1. Safely load your image list
local status_ok, dashboard_themes = pcall(require, "config.dashboard_art")
if not status_ok then
  dashboard_themes = { { image = "", text = { "Welcome back!" } } }
end

-- 2. Select a random pathway symbol on startup
math.randomseed(os.time())
local chosen_theme = dashboard_themes[math.random(#dashboard_themes)]

-- 3. Build the standard symbol command string dynamically
local image_cmd = "echo 'No Image Found'"
if chosen_theme and chosen_theme.image and chosen_theme.image ~= "" then
  image_cmd = "chafa '" .. chosen_theme.image .. "' --format symbols | sed 's/^/        /' ; tail -f /dev/null"
end

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    dashboard = {
      enabled = true,
      sections = {
        -- 1. The Terminal Image Block (Top)
        {
          section = "terminal",
          cmd = image_cmd,
          height = 25,
          padding = 1,
          auto_close = true,
          interactive = false,
        },
        -- 2. Pathway Sequence Text (Directly Underneath)
        {
          text = type(chosen_theme.text) == "table" and table.concat(chosen_theme.text, "\n") or chosen_theme.text,
          hl = "SnacksDashboardDesc",
          padding = 1
        },
        -- 3. Menu Keys
        { section = "keys",   gap = 1, padding = 1 },
        -- 4. Startup Performance Stats (Bottom)
        { section = "startup" },
      },
    },
  },
}
