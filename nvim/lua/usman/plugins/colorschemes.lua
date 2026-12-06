vim.pack.add({
    "https://github.com/bluz71/vim-nightfly-colors",
    "https://github.com/folke/tokyonight.nvim",
    "https://github.com/bluz71/vim-moonfly-colors",
    "https://github.com/ellisonleao/gruvbox.nvim",
    "https://github.com/EdenEast/nightfox.nvim",
    { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
})

-- INFO: config - vim-nightfly-colors
-- Shared window separator characters (optional)
vim.opt.fillchars = {
    horiz = "━",
    horizup = "┻",
    horizdown = "┳",
    vert = "┃",
    vertleft = "┫",
    vertright = "┣",
    verthoriz = "╋",
}

pcall(function()
    vim.g.nightflyCursorColor = true
    vim.g.nightflyItalics = true
    vim.g.nightflyNormalFloat = false
    vim.g.nightflyTerminalColors = true
    vim.g.nightflyTransparent = true
    vim.g.nightflyUndercurls = true
    vim.g.nightflyVirtualTextColor = true
    vim.g.nightflyWinSeparator = 2
end)

-- INFO: config - vim-moonfly-colors
pcall(function()
    vim.g.moonflyCursorColor = true
    vim.g.moonflyItalics = true
    vim.g.moonflyNormalFloat = false
    vim.g.moonflyTerminalColors = true
    vim.g.moonflyTransparent = false
    vim.g.moonflyUndercurls = true
    vim.g.moonflyVirtualTextColor = true
    vim.g.moonflyWinSeparator = 2
end)

-- INFO: config - tokyonight
pcall(function()
    require("tokyonight").setup({
        style = "night", -- "storm" | "night" | "moon" | "day"
        transparent = false,
        styles = {
            sidebars = "transparent",
            floats = "transparent",
        },
        on_highlights = function(hl, c)
            local prompt = "#2d3149"
            hl.TelescopeNormal = { bg = c.bg_dark, fg = c.fg_dark }
            hl.TelescopeBorder = { bg = c.bg_dark, fg = c.bg_dark }
            hl.TelescopePromptNormal = { bg = prompt }
            hl.TelescopePromptBorder = { bg = prompt, fg = prompt }
            hl.TelescopePromptTitle = { bg = prompt, fg = prompt }
            hl.TelescopePreviewTitle = { bg = c.bg_dark, fg = c.bg_dark }
            hl.TelescopeResultsTitle = { bg = c.bg_dark, fg = c.bg_dark }
        end,
    })
end)

-- INFO: config - gruvbox
pcall(function()
    require("gruvbox").setup({
        terminal_colors = true,
        undercurl = true,
        underline = true,
        bold = true,
        italic = {
            strings = true,
            emphasis = true,
            comments = true,
            operators = false,
            folds = true,
        },
        strikethrough = true,
        invert_selection = false,
        invert_signs = false,
        invert_tabline = true,
        inverse = true,
        contrast = "",
        palette_overrides = {
            dark0 = "#1c1c1c",
        },
        overrides = {},
        dim_inactive = false,
        transparent_mode = false,
    })
end)

-- INFO: config - nightfox
pcall(function()
    require("nightfox").setup({})
end)

-- INFO: config - catppuccin
pcall(function()
    require("catppuccin").setup({
        flavour = "auto",
        background = {
            light = "latte",
            dark = "mocha",
        },
        transparent_background = false,
        float = {
            transparent = true,
            solid = false,
        },
        term_colors = false,
        dim_inactive = {
            enabled = true,
            shade = "dark",
            percentage = 0.15,
        },
        no_italic = false,
        no_bold = false,
        no_underline = false,
        styles = {
            comments = {},
            conditionals = { "italic" },
            loops = {},
            functions = { "bold" },
            keywords = {},
            strings = {},
            variables = {},
            numbers = {},
            booleans = {},
            properties = {},
            types = {},
            operators = {},
        },
        lsp_styles = {
            virtual_text = {
                errors = { "italic" },
                hints = { "italic" },
                warnings = { "italic" },
                information = { "italic" },
                ok = { "italic" },
            },
            underlines = {
                errors = { "underline" },
                hints = { "underline" },
                warnings = { "underline" },
                information = { "underline" },
                ok = { "underline" },
            },
            inlay_hints = {
                background = true,
            },
        },
        color_overrides = {},
        custom_highlights = {},
        auto_integrations = true,
        integrations = {
            cmp = true,
            gitsigns = true,
            nvimtree = true,
            notify = false,
            mini = {
                enabled = true,
                indentscope_color = "",
            },
        },
    })
end)

-- INFO: available colorschemes. enable only one
local active_theme = "gruvbox"

-- nightfly, moonfly
-- tokyonight-night, tokyonight-storm, tokyonight-moon, tokyonight-day
-- gruvbox
-- nightfox, duskfox, nordfox, terafox, carbonfox, dayfox, dawnfox
-- catppuccin-mocha, catppuccin-macchiato, catppuccin-frappe, catppuccin-latte

local applied = pcall(vim.cmd.colorscheme, active_theme)
if not applied then
    vim.notify(
        ("Theme '%s' not ready yet — restart Neovim after install"):format(active_theme),
        vim.log.levels.WARN
    )
end

