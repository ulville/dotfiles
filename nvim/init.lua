-- My NVIM Config Yay!

-- Need to set mapleader *before* loading lazy
vim.g.mapleader = " "

-- Load lazy.vim package manager
require("config.lazy")

-- My Custom Settings and Key Mappings etc.
require("ulville")

