local M = {}

--- Registers a WhichKey group cleanly from any plugin file
--- @param prefix string The key prefix (e.g., "<leader>b")
--- @param group_name string The display name for the group (e.g., "󰓩 Buffers")
function M.add_wk_group(prefix, group_name)
  vim.api.nvim_create_autocmd("User", {
    pattern = "VeryLazy",
    callback = function()
      local ok, wk = pcall(require, "which-key")
      if ok then
        wk.add({
          { prefix, group = group_name },
        })
      end
    end,
  })
end

return M
