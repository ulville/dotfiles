local modules = {
    "vim-opts",
    "remap",
    "yank-hl",
    "colorcycle",
    "lsp",
}

for i, module in ipairs(modules) do
    require("ulville." .. module)
end

