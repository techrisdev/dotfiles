return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")
      dapui.setup({ border = "rounded" })
      require("nvim-dap-virtual-text").setup()
      dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end

      local lldb = vim.fn.exepath("lldb-dap")
      if lldb == "" and vim.fn.executable("xcrun") == 1 then
        lldb = vim.trim(vim.fn.system({ "xcrun", "-f", "lldb-dap" }))
      end
      if lldb ~= "" then
        dap.adapters.lldb = { type = "executable", command = lldb, name = "lldb" }
        dap.configurations.cpp = {
          { name = "Launch executable", type = "lldb", request = "launch", program = function() return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file") end, cwd = "${workspaceFolder}", stopOnEntry = false, args = {} },
        }
        dap.configurations.c = dap.configurations.cpp
        dap.configurations.swift = {
          { name = "Launch Swift executable", type = "lldb", request = "launch", program = function() return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/.build/debug/", "file") end, cwd = "${workspaceFolder}", stopOnEntry = false, args = {} },
        }
      else
        vim.notify("lldb-dap not found. Install Xcode Command Line Tools or configure LLDB.", vim.log.levels.WARN)
      end
    end,
  },
}
