local servers = {
    "ansiblels",
    "bashls",
    "gopls",
    "luals",
    "nimlangserver",
    "pyright",
}

-- Drop noisy info-level status toasts from nimlangserver
local orig = vim.lsp.handlers["window/showMessage"]
vim.lsp.handlers["window/showMessage"] = function(err, params, ctx, config)
    local client = vim.lsp.get_client_by_id(ctx.client_id)
    if client and client.name == "nimlangserver" then
        if params and params.type == vim.lsp.protocol.MessageType.Info then
            local msg = params.message or ""
            if msg:match("^Nimsuggest initialized") or msg:match("^Opening ") then
                return
            end
        end
    end
    return orig(err, params, ctx, config)
end

vim.lsp.config("*", { root_markers = { ".git" } })
vim.lsp.semantic_tokens.enable(false)
vim.lsp.enable(servers)
