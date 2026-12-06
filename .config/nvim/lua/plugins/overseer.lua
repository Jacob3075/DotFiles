return {
  "stevearc/overseer.nvim",
  cmd = {
    "OverseerRun",
    "OverseerToggle",
    "OverseerOpen",
    "OverseerClose",
    "OverseerShell",
    "OverseerTaskAction",
  },
  keys = {
    { "<leader>or", "<cmd>OverseerRun<cr>",        desc = "Overseer Run Task" },
    { "<leader>ot", "<cmd>OverseerToggle<cr>",     desc = "Overseer Panel" },
    { "<leader>oa", "<cmd>OverseerTaskAction<cr>", desc = "Overseer Task Action" },
    -- Rerun the last task immediately
    { "<leader>,,", function()
        local overseer = require("overseer")
        local tasks = overseer.list_tasks({ sort = function(a, b) return (a.time_start or 0) > (b.time_start or 0) end })
        if vim.tbl_isempty(tasks) then
          vim.notify("No recent tasks found", vim.log.levels.WARN)
        else
          overseer.run_action(tasks[1], "restart")
        end
      end, desc = "Overseer Rerun Last Task" },
  },
  -- Plain opts: lazy.nvim calls require("overseer").setup(opts) when the plugin loads
  -- (on a command, a key above, or the first require("overseer") from rust.lua).
  opts = {
    task_list = {
      direction = "bottom",
      min_height = 8,
      max_height = 12,
    },
    -- Global behaviors applied to all tasks
    component_aliases = {
      default = {
        { "on_output_quickfix",    open = false },             -- Push errors to quickfix window without jumping focus
        { "on_result_diagnostics", remove_on_restart = true }, -- Mirror compilation errors as native diagnostics
        "on_exit_set_status",
        "on_complete_notify",
        "unique", -- If you launch "cargo run" again, it auto-kills the old process
        -- Show logs in the bottom panel (task list + output) without stealing focus
        { "open_output", on_start = "always", direction = "dock", focus = false },
      },
    },
  },
}
