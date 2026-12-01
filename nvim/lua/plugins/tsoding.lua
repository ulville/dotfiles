return {
  "khatibomar/tsoding.nvim",
  lazy = false,
  -- priority = 1000,
  opts = {
        -- transparent = true
    },
  config = function(_, opts)
    require("tsoding").setup(opts)
    -- vim.cmd.colorscheme("tsoding")
  end,
}
