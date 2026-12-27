local capabilities = require("blink.cmp").get_lsp_capabilities()

local servers = {
	"ansible-language-server",
	"asm-lsp",
	"basedpyright",
	"bash-language-server",
	"clangd",
	"docker-language-server",
	"gopls",
	"lua-language-server",
	"rust-analyzer",
	"slangd",
	"terraform-ls",
	-- "nil",
}

for _, server in ipairs(servers) do
	local config = require("ink.lsp.servers." .. server)

	config.capabilities = capabilities

	vim.lsp.config(server, config)
	vim.lsp.enable(server)
end
