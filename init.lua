if vim.fn.has("nvim-0.11") ~= 1 then
    vim.o.loadplugins = false
    vim.notify("This config requires neovim 0.11 and above", vim.log.levels.WARN)
    return
end

require("config.options")

local modules = {
    "config.lazy",
    "config.keymaps",
    "config.autocmd",
    "config.commands",
    "config.lsp",
    "config.diagnostics",
}

for _, module in pairs(modules) do
    local ok, err = pcall(require, module)
    if not ok then
        vim.notify(("Failed to load %s:\n%s"):format(module, err), vim.log.levels.ERROR)
        break
    end
end
