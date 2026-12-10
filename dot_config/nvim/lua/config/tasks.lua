local M = {}

local function swift_package_root()
  local root = vim.fs.root(0, { "Package.swift" })
  if not root then
    vim.notify("No Package.swift found in this project", vim.log.levels.WARN)
  end
  return root
end

function M.run(task)
  local root = swift_package_root()
  if not root then return end

  local command = task == "build" and { "swift", "build" } or { "swift", "run" }
  vim.cmd("botright 12new")
  local buf = vim.api.nvim_get_current_buf()
  vim.bo[buf].buflisted = true
  vim.api.nvim_buf_set_name(buf, "Swift " .. (task == "build" and "Build" or "Run"))
  vim.fn.termopen(command, {
    cwd = root,
    on_exit = function(_, code)
      vim.schedule(function()
        vim.notify((task == "build" and "Swift build" or "Swift run") .. (code == 0 and " finished" or (" failed (exit " .. code .. ")")), code == 0 and vim.log.levels.INFO or vim.log.levels.ERROR)
      end)
    end,
  })
  vim.cmd("startinsert")
end

return M
