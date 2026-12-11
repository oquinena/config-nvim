-- Rex's built-in "Basalt Shore" terminal theme, from
-- /Applications/Rex.app/.../SuperUI_SuperDesignTokens.bundle/.../themes.json
require("mini.base16").setup({
  palette = {
    base00 = "#14181a", -- background
    base01 = "#1f2527", -- ansi 0
    base02 = "#23393c", -- selection
    base03 = "#576466", -- ansi 8 (comments)
    base04 = "#a9b7b7", -- ansi 7
    base05 = "#c8d3d3", -- foreground
    base06 = "#e5eded", -- ansi 15
    base07 = "#e5eded",
    base08 = "#dd7a72", -- red
    base09 = "#ea948d", -- bright red (no orange in the theme)
    base0A = "#d2b071", -- yellow
    base0B = "#7cbfa0", -- green
    base0C = "#66c2b5", -- cyan
    base0D = "#729fc0", -- blue
    base0E = "#a68fc0", -- magenta
    base0F = "#8fb8d4", -- bright blue
  },
})
vim.g.colors_name = "basalt-shore"
