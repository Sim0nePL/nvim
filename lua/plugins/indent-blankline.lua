return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	---@module "ibl"
	---@type ibl.config
	opts = {	},
	init = function ()
		vim.api.nvim_set_hl(0, "IblScope", { fg = "#37628a" })
	end
}
