vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

vim.lsp.config("neocmake", {})
vim.lsp.enable("neocmake")

vim.lsp.config("clangd", {})
vim.lsp.enable("clangd")

vim.lsp.config("hls", {})
vim.lsp.enable("hls")

vim.lsp.config("nil_ls", {})
vim.lsp.enable("nil_ls")

vim.lsp.config("texlab", {
    on_attach = function(client, bufnr)
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
    end,
})
vim.lsp.enable("texlab")

vim.lsp.config("rust_analyzer", {})
vim.lsp.enable("rust_analyzer")
