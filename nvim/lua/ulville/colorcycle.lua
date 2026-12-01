vim.api.nvim_create_user_command(
    'ColorNext',
    function()
        local lua_idx = nil
        local colorlist = vim.fn.getcompletion('', 'color')
        if vim.g.ulv_color_index == nil then
            local current_color_scheme = vim.api.nvim_exec2('colorscheme', { output = true }).output
            local idx = vim.fn.index(colorlist, current_color_scheme)
            lua_idx = idx + 1
        else
            lua_idx = vim.g.ulv_color_index
        end
        local next_lua_idx = lua_idx + 1
        -- local color = next_lua_idx > #colorlist and colorlist[1] or colorlist[next_lua_idx]
        next_lua_idx = ((next_lua_idx - 1) % #colorlist) + 1
        local color = colorlist[next_lua_idx]
        vim.cmd("colorscheme " .. color)
        vim.g.ulv_color_index = next_lua_idx
        -- print("Old index: " .. lua_idx .. " New index: " .. next_lua_idx .. " len: " .. #colorlist)
        print(color)
    end,
    {
        desc = 'Cycle forward through colorschemes'
    }
)

vim.api.nvim_create_user_command(
    'ColorPrev',
    function()
        local lua_idx = nil
        local colorlist = vim.fn.getcompletion('', 'color')
        if vim.g.ulv_color_index == nil then
            local current_color_scheme = vim.api.nvim_exec2('colorscheme', { output = true }).output
            local idx = vim.fn.index(colorlist, current_color_scheme)
            lua_idx = idx + 1
        else
            lua_idx = vim.g.ulv_color_index
        end
        local next_lua_idx = lua_idx - 1
        -- local color = next_lua_idx > #colorlist and colorlist[1] or colorlist[next_lua_idx]
        next_lua_idx = ((next_lua_idx - 1) % #colorlist) + 1
        local color = colorlist[next_lua_idx]
        vim.cmd("colorscheme " .. color)
        vim.g.ulv_color_index = next_lua_idx
        -- print("Old index: " .. lua_idx .. " New index: " .. next_lua_idx .. " len: " .. #colorlist)
        print(color)
    end,
    {
        desc = 'Cycle backwards through colorschemes'
    }
)
