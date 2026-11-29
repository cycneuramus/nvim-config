return {
    {
        "mason-org/mason.nvim",
        cmd = "Mason",
        opts = {},
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        cmd = { "MasonToolsInstall", "MasonToolsUpdate" },
        dependencies = { "mason-org/mason.nvim" },
        opts = {
            ensure_installed = {
                "ansible-language-server",
                "ansible-lint",
                "bash-language-server",
                "basedpyright",
                "goimports", -- FIXME make conditional on go version
                "gopls", -- FIXME make conditional on go version
                "lua-language-server",
                "mdformat",
                "nimlangserver",
                "prettierd",
                "shellcheck",
                "shfmt",
                "stylua",
            },
            run_on_start = false,
        },
    },
}
