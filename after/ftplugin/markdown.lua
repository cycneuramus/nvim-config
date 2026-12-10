local function map_surround(lhs, pre, post, desc)
    vim.keymap.set("x", lhs, string.format("c%s<ESC>pa%s<ESC>", pre, post), { buffer = true, desc = desc })
end

-- Make for a clean buffer
vim.opt_local.number = false
vim.opt_local.signcolumn = "no"

-- Continue list items on newline (using commentstrings)
vim.opt_local.comments = { "b:*", "b:-", "b:+", "n:>" }
vim.opt_local.formatoptions:append("ro")

-- Workaround for https://github.com/MeanderingProgrammer/render-markdown.nvim/issues/204
-- vim.opt_local.wrap = false
-- vim.opt_local.textwidth = 88
-- vim.opt_local.formatoptions:append("t")
