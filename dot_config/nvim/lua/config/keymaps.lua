local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Basic editing/navigation.
map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>confirm q<CR>", { desc = "Quit" })
map("n", "<leader>Q", "<cmd>qa<CR>", { desc = "Quit all" })
map("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file explorer" })
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Search project" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Find buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Search help" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", { desc = "Recent files" })
map("n", "<leader>gg", "<cmd>LazyGit<CR>", { desc = "Lazygit" })
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Diagnostics" })
map("n", "<leader>u", "<cmd>UndotreeToggle<CR>", { desc = "Undo tree" })

-- Keep familiar Vim editing semantics. Indent selection/current line with Ctrl+Shift+I.
map("n", "<C-S-i>", "==", { desc = "Indent current line" })
map("x", "<C-S-i>", "=", { desc = "Indent selection" })
map("i", "<C-S-i>", "<C-t>", { desc = "Indent insert line" })

-- A new empty buffer, analogous to Zed's New File command.
map("n", "<C-S-n>", "<cmd>enew<CR>", { desc = "New file" })

-- LSP actions (buffer-local maps are also installed on LspAttach in lsp.lua).
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
map("n", "gr", vim.lsp.buf.references, { desc = "References" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>cf", function() vim.lsp.buf.format({ async = true }) end, { desc = "Format buffer" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })

-- AI assistant.
map("n", "<leader>aa", "<cmd>AvanteAsk<CR>", { desc = "Ask local AI" })
map("v", "<leader>aa", "<cmd>AvanteAsk<CR>", { desc = "Ask about selection" })
map("n", "<leader>at", "<cmd>AvanteToggle<CR>", { desc = "Toggle AI panel" })
map("n", "<leader>ae", "<cmd>AvanteEdit<CR>", { desc = "AI edit selection" })

-- Debugging.
map("n", "<F5>", function() require("dap").continue() end, { desc = "Debug continue" })
map("n", "<F10>", function() require("dap").step_over() end, { desc = "Debug step over" })
map("n", "<F11>", function() require("dap").step_into() end, { desc = "Debug step into" })
map("n", "<F12>", function() require("dap").step_out() end, { desc = "Debug step out" })
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Toggle breakpoint" })
map("n", "<leader>du", function() require("dapui").toggle() end, { desc = "Toggle debug UI" })

-- Swift task shortcuts. Kitty + a recent Neovim are recommended for modified keys.
map("n", "<C-S-b>", function() require("config.tasks").run("build") end, { desc = "Swift build" })
map("n", "<C-S-r>", function() require("config.tasks").run("run") end, { desc = "Swift run" })

map("n", "<C-e>", "<cmd>Neotree filesystem toggle reveal left<CR>", {
	desc = "Toggle file manager",
})

map("n", "<C-i>", "gg=G", {
	desc = "Indent entire file",
})
