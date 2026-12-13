return {
	"EdenEast/nightfox.nvim",
	priority = 1000, -- make sure to load this before all the other start plugins
	opts = {
		options = {
			transparent = true,
			styles = {
				comments = "italic",
				keywords = "bold",
				types = "italic,bold",
			}
		}
	}
}
