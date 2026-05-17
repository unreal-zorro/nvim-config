-- Basic Config
require("core.configs")
require("core.mappings")
require("core.lazy")

vim.diagnostic.config({
	virtual_text = true, -- Shows the warning/error message inline
	signs = true, -- Shows an icon in the sign column
	update_in_insert = true, -- Updates diagnostics while in insert mode
	float = { -- Configuration for the floating window
		border = "rounded",
		source = "if_many",
		header = "",
		prefix = "",
	},
	severity_sort = false,
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = {
				-- Tell the language server to recognize the 'vim' global
				globals = { "vim" },
			},
			workspace = {
				-- Make the server aware of Neovim runtime files
				library = vim.api.nvim_get_runtime_file("", true),
			},
		},
	},
})
vim.lsp.enable("lua_ls")
