vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.autoindent = true
vim.opt.tabstop = 4
vim.opt.softtabstop=0
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.smarttab = true

vim.opt.cursorline = true

vim.opt.scrolloff = 5
-- vim.opt.colorcolumn = "80"

-- set listchars=tab:↦\ ,eol:↲,space:·,trail:›,extends:⟩,precedes:⟨,nbsp:␣
local n2c = function (num)
    return vim.fn.nr2char(num, true)
end

vim.opt.listchars = string.format(
    "tab:%s ,space:%s,trail:%s,extends:%s,precedes:%s,nbsp:%s",
    n2c(0x21a6), n2c(0x00b7), n2c(0x203a), n2c(0x27e9), n2c(0x27e8), n2c(0x2423)
)

if vim.env.TERM == "linux" then
    vim.opt.listchars = "tab:> ,space:·,trail:@,extends:},precedes:{,nbsp:_"
end


vim.cmd.colorscheme "catppuccin-nvim"

