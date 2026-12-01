return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons", -- optional, but recommended
        },
        lazy = false, -- neo-tree will lazily load itself
        config = function()
            vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", {})
            require('neo-tree').setup({
                filesystem = {
                    filtered_items = {
                        hide_dotfiles = false,
                        hide_hidden = false, -- only works on Windows for hidden files/directories
                    },
                    window = {
                        mappings = {
                            ["Z"] = "expand_all_subnodes"
                        }
                    }
                }
            })
        end
    }
}
