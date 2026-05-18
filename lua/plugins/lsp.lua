return {
	{
		"neovim/nvim-lspconfig",
		config = function()
			-- local lspconfig = require('lspconfig')
			-- lspconfig.lua_ls.setup({})
			-- lspconfig.gopls.setup({})
			vim.lsp.config("lua_ls", {})
			-- local lspconfig = require('lspconfig')
			-- lspconfig.lua_ls.setup({})
			vim.lsp.enable("lua_ls")
			vim.lsp.enable("gopls")
			vim.lsp.enable("tsserver")
			-- local capabilities = vim.lsp.protocol.make_client_capabilities()
			-- capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)
			-- Sntup language servers.
			-- local lspconfig = require('lspconfig')
			-- lspconfig.pyright.setup {}
			-- lspconfig.tsserver.setup {}
			-- lspconfig.prismals.setup {}
			-- lspconfig.cssls.setup {
			--     capabilities = capabilities
			-- }
			-- lspconfig.golangci_lint_ls.setup {}
			vim.lsp.config("rust_analyzer", {
				settings = {
					["rust_analyzer"] = {
						diagnostics = {
							enable = true,
							experimental = {
								enable = true,
							},
						},
					},
				},
			})
			-- Global mappings.
			-- See `:help vim.diagnostic.*` for documentation on any of the below functions
			vim.keymap.set("n", "<leader>lD", vim.diagnostic.open_float)
			-- Previous diagnostic
			vim.keymap.set("n", "[d", function()
				vim.diagnostic.jump({ count = -1, float = true })
			end, { desc = "Go to previous diagnostic" })
			-- Next diagnostic
			vim.keymap.set("n", "]d", function()
				vim.diagnostic.jump({ count = 1, float = true })
			end, { desc = "Go to next diagnostic" })
			vim.keymap.set("n", "<leader>ld", vim.diagnostic.setloclist)

			-- Use LspAttach autocommand to only map the following keys
			-- after the language server attaches to the current buffer
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", {}),
				callback = function(ev)
					-- Enable completion triggered by <c-x><c-o>
					vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

					local opts = { buffer = ev.buf }
					vim.keymap.set("n", "gd", vim.lsp.buf.declaration, opts)
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
					vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
					-- vim.keymap
					--     .set('n', '<Leader>sa', vim.lsp.buf.add_workspace_folder, opts)
					-- vim.keymap.set('n', '<Leader>sr', vim.lsp.buf.remove_workspace_folder,
					--                opts)
					-- vim.keymap.set('n', '<Leader>sl', function()
					--     print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
					-- end, opts)
					vim.keymap.set("n", "<Leader>D", vim.lsp.buf.type_definition, opts)
					vim.keymap.set("n", "<Leader>lr", vim.lsp.buf.rename, { buffer = ev.buf, desc = "Rename Symbol" })
					vim.keymap.set({ "n", "v" }, "<Leader>la", vim.lsp.buf.code_action, opts)
					-- vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
					vim.keymap.set("n", "<Leader>lf", function()
						vim.lsp.buf.format({ async = true })
					end, opts)
				end,
			})
		end,
	},
}
