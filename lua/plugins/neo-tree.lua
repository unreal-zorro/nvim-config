return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	config = function()
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none", fg = "none" })
		vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none", fg = "none" })
		vim.diagnostic.config({
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = " ",
					[vim.diagnostic.severity.WARN] = " ",
					[vim.diagnostic.severity.INFO] = " ",
					[vim.diagnostic.severity.HINT] = "",
				},
			},
		})
		require("neo-tree").setup({
			close_if_last_window = false,
			filesystem = {
				filtered_items = {
					visible = true, -- This makes them visible instead of hidden
					hide_dotfiles = true, -- Do not hide files starting with a dot
					hide_gitignored = true, -- Do not hide git-ignored files
					hide_by_name = {
						--"node_modules",
					},
					never_show = {
						--".git",
						--".DS_Store",
					},
					-- show_hidden_count = true,
				},
			},
			window = {
				mappings = {
					-- Collapse folder (or go to parent if already collapsed)
					["<Left>"] = "close_node",
					["h"] = "close_node", -- Optional: use 'h' like standard Vim

					-- Expand folder (or open file)
					["<Right>"] = "open",
					["l"] = "open", -- Optional: use 'l' like standard Vim
				},
			},
		})
	end,
}
