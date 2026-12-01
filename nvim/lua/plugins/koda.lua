return {
    "oskarnurm/koda.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    -- priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
        require("koda").setup({
                -- colors = {dark = { dim = "#303030" },}
            on_highlights = function(hl, c)
                hl.NonText = {fg = c.line}
            end,
        })
        -- vim.cmd("colorscheme koda")
    end,
}
