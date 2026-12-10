local ansible_dirs = {
    "defaults",
    "host_vars",
    "group_vars",
    "playbooks",
    "roles/.*/tasks",
    "roles/.*/handlers",
    "tasks",
    "molecule",
}
local ansible_ft = { "yaml.ansible", { priority = 10 } }
local ansible_patterns = {
    [".*/[^/]*ansible[^/]*/.*%.ya?ml"] = ansible_ft,
    [".*/playbook.*%.ya?ml"] = ansible_ft,
}

for _, dir in ipairs(ansible_dirs) do
    ansible_patterns[".*/" .. dir .. "/.*%.ya?ml"] = ansible_ft
end

vim.filetype.add({
    extension = {
        env = "dotenv",
    },
    filename = {
        [".env"] = "dotenv",
    },
    pattern = vim.tbl_extend("force", {
        ["Caddyfile.*"] = "caddy",
        [".*%.ya?ml.*"] = "yaml",
        [".*/waybar/config"] = "jsonc",
        [".*/mako/config"] = "dosini",
        [".*/isyncrc"] = "config",
        [".*/dunstrc"] = "dosini",
        [".*/kitty/.+%.conf"] = "kitty",
        ["%.env%.[%w_.-]+"] = "dotenv",
        ["docker%-compose%.y.?ml"] = { "yaml.docker-compose", { priority = 20 } },
    }, ansible_patterns),
})
