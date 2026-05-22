do
	local ok
	ok, _G.nixInfo = pcall(require, vim.g.nix_info_plugin_name)
	if not ok then
		package.loaded[vim.g.nix_info_plugin_name] = setmetatable({}, {
			__call = function(default, _)
				return default
			end,
		})
		_G.nixInfo = require(vim.g.nix_info_plugin_name)
	end
	nixInfo.isNix = vim.g.nix_info_plugin_name ~= nil

	nixInfo.lze = setmetatable(require("lze"), getmetatable(require("lzextras")))
	function nixInfo.get_nix_plugin_path(name)
		return nixInfo(nil, "plugins", "lazy", name) or nixInfo(nil, "plugins", "start", name)
	end
end

nixInfo.lze.register_handlers({ nixInfo.lze.lsp })

---------------------------------------------------------------------

_G.lsp_attach = function(_, bufnr)
	print("Global handler called")
	vim.api.nvim_buf_create_user_command(bufnr, "Hello", function(_)
		print("It's alive!")
	end, {})
end

nixInfo.lze.load({
	{
		"nvim-lspconfig",
		auto_enable = true,
		lsp = function(plugin)
			print("Loaded " .. plugin.name)
			vim.lsp.config(plugin.name, plugin.lsp or {})
			vim.lsp.enable(plugin.name)
		end,
		before = function(_)
			vim.lsp.config("*", { on_attach = _G.lsp_attach })
		end,
	},
})

---------------------------------------------------------------------

-- Uncomment the following to make rust-analuzer work:
--[[
vim.g.rustaceanvim = {
	server = {
		on_attach = lsp_attach,
	},
}
]]

-- Or alternatively:
--[[
vim.lsp.config(
    "rust-analyzer", { on_attach = lsp_attach }
)
]]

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
			on_attach = lsp_attach, -- Seems to have no effect!
		},
		before = function(_) -- Also seems to have no effect, neither does `after`
			vim.lsp.config("rust-analyzer", { on_attach = lsp_attach })
		end,
	},
})
