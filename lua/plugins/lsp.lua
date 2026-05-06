local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Set global defaults for all LSP clients
vim.lsp.config("*", {
	capabilities = capabilities,
})

local servers = {
	"pyright",
	"texlab",
	"nixd",
	"lua_ls",
	"clangd",
	"rust_analyzer",
	"gopls",
}

for _, server in ipairs(servers) do
	vim.lsp.enable(server)
end
