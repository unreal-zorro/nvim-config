return {
	{
		"nvim-treesitter/nvim-treesitter",
		config = function()
			require("nvim-treesitter.configs").setup({
				-- require('nvim-treesitter').install({ 'rust', 'javascript', 'lua', 'go' }),
				ensure_installed = { "rust", "javascript", "lua", "go", "typescript" },
				auto_install = true,
				highlight = {
					enable = true,
				},
				modules = {},
				sync_install = false,
				ignore_install = {},
			})
		end,
	},
}
