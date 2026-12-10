return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	lazy = false,

	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons",
	},

	opts = {
		close_if_last_window = false,
		filesystem = {
			follow_current_file = {
				enabled = true,
			},
		},
	},

	config = function(_, opts)
		require("neo-tree").setup(opts)

		vim.api.nvim_create_autocmd("VimEnter", {
			callback = function()
				if vim.fn.argc() == 0 then
					vim.cmd("Neotree filesystem show left")
				end
			end,
		})
	end,
}
