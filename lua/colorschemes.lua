local M = {}

-- theme setup
local function setup_github_theme()
    require("github-theme").setup({
        groups = {
            all = { StatusLine = { fg = "fg2", bg = "bg2" } },
        },
    })
end

local function setup_vague_theme()
    require("vague").setup({
        bold = false,
        italic = false,
        on_highlights = function(hl, colors) end,
        colors = {
            -- func = "#bc96b0",
            -- keyword = "#787bab",
            -- string = "#8a739a",
            -- number = "#8f729e",
            
            -- higher contrast ver. of the modified vague theme at https://github.com/vimichael/my-nvim-config/blob/main/lua/plugins/colorscheme.lua
            func = "#ce9ebf",
            keyword = "#888cc4",
            string = "#9f81b5",
            number = "#a680b9",

            bg = "#0f0f10",
            fg = "#dadada",
            floatBorder = "#949494",
            comment = "#6c6ca0",
            builtin = "#c0e2dc",
            property = "#cecee3",
            constant = "#b9b9df",
            parameter = "#cba5ce",
            error = "#e67089",
            warning = "#fbca8e",
            hint = "#8da6f3",
            operator = "#97acc7",
            type = "#a4c3cd",
            plus = "#8ab969",
            delta = "#fbca8e",
        },
    })
end

M.items = {
    {
        name = "github-nvim-theme",
        repo = "https://github.com/projekt0n/github-nvim-theme",
        setup = setup_github_theme,
    },
    {
        name = "vague-theme",
        repo = "https://github.com/vague-theme/vague.nvim",
        setup = setup_vague_theme,
    },
}

M.fallback = "github_dark_default"

return M
