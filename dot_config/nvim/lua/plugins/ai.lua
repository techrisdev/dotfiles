return {
	{
		"yetone/avante.nvim",
		event = "VeryLazy",
		version = false,
		build = "make",
		dependencies = {

			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			{
				"ColinKennedy/mega.cmdparse",
				dependencies = {
					"ColinKennedy/mega.logging",
				},
			},
			"nvim-mini/mini.pick",
			"nvim-treesitter/nvim-treesitter",
			"stevearc/dressing.nvim",
			"ibhagwan/fzf-lua",
			"echasnovski/mini.icons",
			{
				"HakonHarnes/img-clip.nvim",
				event = "VeryLazy",
				opts = { default = { embed_image_as_base64 = false, prompt_for_file_name = false, drag_and_drop = { insert_mode = true } } },
			},
			{ "MeanderingProgrammer/render-markdown.nvim", opts = { file_types = { "markdown", "Avante" } } },
		},
		opts = {
			provider = "ollama",
			mode = "agentic",
			providers = {
				ollama = {
					endpoint = "http://127.0.0.1:11434",
					model = "qwen3.5:4b-mlx",
					timeout = 120000,
					extra_request_body = {
						options = { temperature = 0.2, num_ctx = 8192, keep_alive = "5m" },
					},
				},
			},
			behaviour = {
				auto_suggestions = false,
				auto_set_highlight_group = true,
				auto_set_keymaps = true,
				auto_apply_diff_after_generation = false,
				support_paste_from_clipboard = true,
			},
			windows = {
				position = "right",
				width = 38,
				sidebar_header = { enabled = true, align = "center" },
				input = { prefix = "> ", height = 8 },
				edit = { border = "rounded" },
				ask = { floating = false, border = "rounded" },
			},
		},
	},
}
