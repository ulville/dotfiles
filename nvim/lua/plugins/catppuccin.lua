return {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
        require("catppuccin").setup({
            show_end_of_buffer = true,
            auto_integrations = true,
            styles = {
                conditionals = {}
            },
        })
    end
}
