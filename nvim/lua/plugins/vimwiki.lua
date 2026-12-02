return {
    'vimwiki/vimwiki',
    init = function ()
        vim.g.vimwiki_list = {{path = vim.env.NOTE_DIR, syntax = 'markdown', ext = '.md', listsyms = ' .oOx'}}
        vim.g.vimwiki_global_ext = 0
    end
}
