-- Define your LSPs
local servers = {
	lua_ls = {},
	stylua = {},
}

return {
	-- TODO: vir
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPost", "BufNewFile" },
		keys = {
			-- Keymappings
			{ "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" } },
			{ "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Actions" } },
			{ "<leader>gi", vim.lsp.buf.implementation, { desc = "Goto Implementation" } },
			{ "<leader>gd", vim.lsp.buf.definition, { desc = "Goto Definition" } },

			-- { "<leader>fd", require("telescope.builtin").diagnostics, { desc = "Find Diagnostics" } },
		},
		config = function()
			-- Diagnostics
			vim.diagnostic.config({
				severity_sort = true,
				float = {
					border = "rounded",
					source = "if_many",
				},
				underline = { severity = vim.diagnostic.severity.ERROR },
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = "󰅚 ",
						[vim.diagnostic.severity.WARN] = "󰀪 ",
						[vim.diagnostic.severity.INFO] = "󰋽 ",
						[vim.diagnostic.severity.HINT] = "󰌶 ",
					},
				},
				virtual_text = {
					source = "if_many",
					spacing = 2,
					severity = vim.diagnostic.severity.ERROR,
				},
				update_in_insert = false,
				virtual_lines = {
					current_line = true,
				}
			})

			-- LSP config
			for server, config in pairs(servers) do
				if config ~= nil then
					vim.lsp.config(server, config)
				end
				vim.lsp.enable(server)
			end
		end,
		dependencies = {
			{
				"mason-org/mason-lspconfig.nvim",
				opts = {
					ensure_installed = vim.tbl_keys(servers or {}),
				},
			},
			{
				"j-hui/fidget.nvim",
				opts = {
					notification = {
						window = {
							winblend = 0,
						},
					},
				},
			},
		},
	},
	{
		"mason-org/mason.nvim",
		cmd = { "Mason" },
		opts = {
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},
}
