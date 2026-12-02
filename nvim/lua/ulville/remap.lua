-- # CUSTOM KEYMAPS

-- ## Editing Keymaps
-- Open netwr File Explorer
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
-- Hide search highlighting
vim.keymap.set("n", "<leader> ", vim.cmd.nohlsearch)
-- Escape to normal mode from Insert mode with jj
vim.keymap.set("i", "jj", "<esc>")

-- ## Terminal Keymaps
-- Exit from terminal mode to normal mode
vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>")

-- ## Window Keymaps
-- Move between windows
vim.keymap.set('n', '<leader>h', '<C-w>h')
vim.keymap.set('n', '<leader>j', '<C-w>j')
vim.keymap.set('n', '<leader>k', '<C-w>k')
vim.keymap.set('n', '<leader>l', '<C-w>l')

-- ## Lazy Keymaps
-- Update
vim.keymap.set('n', '<leader>u', ':Lazy update<CR>')

-- # Switch colorschemes
-- Next
vim.keymap.set('n', '<leader>cc', ':ColorNext<CR>')
-- Previous
vim.keymap.set('n', '<leader>cx', ':ColorPrev<CR>')

-- Toggle list
vim.keymap.set({'n','v'}, '<leader>ws', ':set list!<CR>')

-- Toggle colorcolumn
vim.keymap.set({'n','i'}, '<c-<>',
    function()
        if (vim.opt.colorcolumn["_value"] == '') then
            vim.opt.colorcolumn = '81'
            print('set colorcolumn=81')
        else
            vim.opt.colorcolumn = ''
            print('set colorcolumn=')
        end
    end
)
vim.keymap.set({'n','i'}, '<c-<><c-<>', ':set colorcolumn=')


-- CD into current files directory
vim.keymap.set('n', '<leader>cd', ':cd %:p:h<CR>')
