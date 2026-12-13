return {
	{
		"nvim-telescope/telescope.nvim",
		event = { "BufReadPost", "BufNewFile" },
		version = "*",
		dependencies = {
			"nvim-lua/plenary.nvim",
			-- optional but recommended
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			-- { "nvim-telescope/telescope-ui-select.nvim" },
		},
		opts = {
			extensions = {
				fzf = {
					fuzzy = true, -- false will only do exact matching
					override_generic_sorter = true, -- override the generic sorter
					override_file_sorter = true, -- override the file sorter
					case_mode = "smart_case", -- or "ignore_case" or "respect_case"
					-- the default case_mode is "smart_case"
				},
				-- ["ui-select"] = {
				-- 	require("telescope.themes").get_cursor(),
				-- },
			},
		},
		config = function(_, opts)
			require("telescope").setup(opts)

			require("telescope").load_extension("fzf")
			-- require("telescope").load_extension("ui-select")
		end,
		keys = {
			{
				mode = "n",
				"<leader>ff",
				function()
					require("telescope.builtin").find_files()
				end,
				desc = "Telescope: Find Files",
			},
			{
				mode = "n",
				"<leader>fg",
				function()
					require("telescope.builtin").live_grep()
				end,
				desc = "Telescope: Live Grep",
			},
			{
				mode = "n",
				"<leader>fb",
				function()
					require("telescope.builtin").buffers()
				end,
				desc = "Telescope: Buffers",
			},
		},
	},
}
