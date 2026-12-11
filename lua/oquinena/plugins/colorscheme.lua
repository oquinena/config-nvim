-- Follows the macOS appearance along with the rest of the stack: kitty
-- (light-theme.auto.conf / dark-theme.auto.conf), tmux (tmux-dark-notify
-- sources ~/.tmux/theme-{rose-pine-dawn,nord}.conf),
-- starship (the `palette =` line, rewritten by the switcher agent) and Claude
-- Code (`"theme": "auto"`).
--
-- Rose Pine Dawn in light, Basalt Shore (colors/basalt-shore.lua, Rex's
-- built-in theme via mini.base16) in dark. dark_notify sets
-- vim.o.background and loads the matching colorscheme when macOS flips, so
-- the switch is live with no restart.
return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,
    config = function()
      require("rose-pine").setup({
        variant = "dawn",
        styles = { italic = true },
      })
    end,
  },

  { "nvim-mini/mini.base16", lazy = false, priority = 1000 },

  {
    -- Watches the macOS appearance, sets vim.o.background and loads the
    -- scheme below. Needs the dark-notify binary:
    -- brew install cormacrelf/tap/dark-notify
    "cormacrelf/dark-notify",
    lazy = false,
    priority = 999, -- after both colorschemes are set up
    config = function()
      -- No dark-notify binary (e.g. on Linux): pick the scheme from
      -- 'background' once instead of following the OS appearance.
      if vim.fn.executable("dark-notify") == 0 then
        vim.cmd.colorscheme(vim.o.background == "light" and "rose-pine" or "basalt-shore")
        return
      end
      require("dark_notify").run({
        schemes = { light = "rose-pine", dark = "basalt-shore" },
      })
    end,
  },
}
