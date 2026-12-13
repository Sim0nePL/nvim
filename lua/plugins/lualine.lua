return {
	"nvim-lualine/lualine.nvim",
	event = { "VeryLazy" },
	init = function()
		vim.opt.showmode = false
	end,
	opts = {},
}
