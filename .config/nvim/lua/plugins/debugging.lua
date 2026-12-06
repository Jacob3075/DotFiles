-- ============================================================
-- plugins/debugging.lua — Debug Adapter Protocol
-- nvim-dap (core) · nvim-dap-ui (UI panels)
--
-- Keybindings mirror the <leader>db* breakpoint group and
-- ,, / ,dd / ,s run/debug bindings from IdeaVim config.
--
-- Language-specific debug adapters (e.g. codelldb for Rust,
-- delve for Go) are added in their respective language files.
-- ============================================================

return {

  -- ── nvim-dap ───────────────────────────────────────────────
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio", -- required by dap-ui
    },
    keys = {
      -- ── Run / Continue (mirrors ,, and ,dd from IdeaVim) ───
      { ",,",           function() require("dap").continue()          end, desc = "Debug: run / continue" },
      { ",dd",          function() require("dap").continue()          end, desc = "Debug: start" },
      -- Stop everything: debug session + any running overseer task (builds, runs, tests)
      { ",s", function()
          local stopped = 0
          local ok, overseer = pcall(require, "overseer")
          if ok then
            for _, task in ipairs(overseer.list_tasks({ status = "RUNNING" })) do
              task:stop()
              stopped = stopped + 1
            end
          end
          local dap = require("dap")
          if dap.session() then
            dap.terminate()
            stopped = stopped + 1
          end
          if stopped == 0 then vim.notify("Nothing running", vim.log.levels.INFO) end
        end, desc = "Stop all runs / builds / tests / debug" },

      -- ── Step controls ───────────────────────────────────────
      { ",n",           function() require("dap").step_over()         end, desc = "Debug: step over" },
      { ",i",           function() require("dap").step_into()         end, desc = "Debug: step into" },
      { ",o",           function() require("dap").step_out()          end, desc = "Debug: step out" },
      { ",rc",          function() require("dap").run_to_cursor()     end, desc = "Debug: run to cursor" },

      -- ── Breakpoints (mirrors <leader>db* from IdeaVim) ──────
      { "<leader>dbb",  function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      { "<leader>dbt",  function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      {
        "<leader>dbe",
        function()
          require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
        end,
        desc = "Edit breakpoint condition",
      },
      {
        "<leader>dba",
        function()
          require("dap").set_breakpoint(nil, nil, vim.fn.input("Log point message: "))
        end,
        desc = "Breakpoint log message",
      },
      {
        "<leader>dbv",
        function() require("dap").list_breakpoints() end,
        desc = "View all breakpoints",
      },

      -- ── DAP UI toggle ────────────────────────────────────────
      {
        "<leader>du",
        function() require("dapui").toggle() end,
        desc = "Debug: toggle UI",
      },
      -- Inspect value under cursor in a float
      {
        "<leader>dk",
        function() require("dapui").eval() end,
        mode = { "n", "v" },
        desc = "Debug: evaluate expression",
      },
    },
    config = function()
      local dap    = require("dap")
      local dapui  = require("dapui")

      dapui.setup()

      -- Auto-open/close UI when a debug session starts/ends
      dap.listeners.before.attach.dapui_config    = function() dapui.open() end
      dap.listeners.before.launch.dapui_config    = function() dapui.open() end
      dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
      dap.listeners.before.event_exited.dapui_config     = function() dapui.close() end

      -- Breakpoint signs
      vim.fn.sign_define("DapBreakpoint",          { text = "●", texthl = "DiagnosticError" })
      vim.fn.sign_define("DapBreakpointCondition", { text = "◉", texthl = "DiagnosticWarn" })
      vim.fn.sign_define("DapLogPoint",            { text = "◆", texthl = "DiagnosticInfo" })
      vim.fn.sign_define("DapStopped",             { text = "▶", texthl = "DiagnosticOk", linehl = "DapStoppedLine" })

      -- ── Language adapters ──────────────────────────────────
      -- Rust: configured in rust.lua via codelldb (mason-managed)
      -- Go:   configured here via delve

      dap.adapters.go = {
        type = "server",
        port = "${port}",
        executable = {
          command = vim.fn.stdpath("data") .. "/mason/bin/dlv",
          args    = { "dap", "-l", "127.0.0.1:${port}" },
        },
      }

      dap.configurations.go = {
        {
          type    = "go",
          name    = "Debug current file",
          request = "launch",
          program = "${file}",
        },
        {
          type    = "go",
          name    = "Debug package",
          request = "launch",
          program = "${workspaceFolder}",
        },
        {
          type    = "go",
          name    = "Debug test",
          request = "launch",
          mode    = "test",
          program = "${file}",
        },
      }
    end,
  },

  -- ── nvim-dap-ui ────────────────────────────────────────────
  {
    "rcarriga/nvim-dap-ui",
    lazy         = true,
    dependencies = "nvim-neotest/nvim-nio",
  },

}
