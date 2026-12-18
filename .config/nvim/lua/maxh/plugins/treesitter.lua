return {
	"nvim-treesitter/nvim-treesitter",
	-- The main branch is a rewrite without the configs module used below or the
	-- ts_utils module jester needs; master keeps both.
	branch = "master",
	build = function()
		require("nvim-treesitter.install").update({ with_sync = true })
	end,
	config = function()
		require("nvim-treesitter.configs").setup({
			ensure_installed = {
				"bash",
				"lua",
				"markdown",
				"markdown_inline",
				"typescript",
			},
			sync_install = false,
			auto_install = true,
			highlight = {
				enable = true,
				additional_vim_regex_highlighting = false,
			},
		})
	end,
}
