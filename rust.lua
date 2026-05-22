-- vim.g.rustaceanvim = {
-- 	-- Plugin configuration
-- 	tools = {},
-- 	-- LSP configuration
-- 	server = {
-- 		on_attach = lsp_attach,
-- 	},
-- }

-- vim.lsp.config("rust-analyzer", { on_attach = lsp_attach })

nixInfo.lze.load({
	{
		"rustaceanvim",
		lsp = {
			filetypes = { "rust" },
		},
	},

	{
		"rust-analyzer",
		lsp = {
			filetypes = { "rust" },
			on_attach = lsp_attach,
		},
	},
	{
		"crates.nvim",
		lazy = true,
		ft = "toml",
		after = function(_)
			require("crates").setup({
				lsp = {
					enabled = true,
					actions = true,
					completion = true,
					hover = true,
				},
			})
		end,
	},
})
