local lsps = {
	"lua_ls",
	"jdtls",
	"rust_analyzer",
	"clangd",
	"matlab_ls",
	"bashls",
	"basedpyright",
}

for _, language in ipairs(lsps) do
	vim.lsp.enable(language)
end
