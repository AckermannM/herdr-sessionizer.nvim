# herdr-sessionizer.nvim

ThePrimeagen's `tmux-sessionizer` nvim integration (`<C-f> -> !tmux neww tmux-sessionizer`), ported
to [herdr](https://herdr.dev). See [herdr-sessionizer](https://github.com/AckermannM/dotfiles/tree/main/herdr-sessionizer)
for the underlying shell script this calls.

Inside a herdr pane, `require("herdr-sessionizer").open()` opens a fresh, focused herdr tab (async,
same pattern a `lazygit` popup uses) and runs `herdr-sessionizer` in it. That tab closes itself once
the picker exits, whether a project was picked or the picker was cancelled. Outside herdr it's a
no-op (just a `vim.notify()` reminder) - the same as the tmux-sessionizer nvim keymap this replaced,
which did nothing when Neovim wasn't already inside tmux.

## Requirements

- [herdr](https://herdr.dev) with `herdr`, `fzf`, and `jq` on `$PATH`
- the [`herdr-sessionizer`](https://github.com/AckermannM/dotfiles/tree/main/herdr-sessionizer) shell script on `$PATH`

## Installation (lazy.nvim)

```lua
{
  "AckermannM/herdr-sessionizer.nvim",
  lazy = false,
  opts = {},
  keys = {
    { "<C-f>", function() require("herdr-sessionizer").open() end, desc = "Open herdr-sessionizer" },
  },
}
```

> [!NOTE]
> LazyVim binds `<C-f>` by default. Its own keymaps.lua load (`VeryLazy`) can clobber a `keys`-based
> lazy-load stub depending on load order. If you hit that, delete the default first and bind
> `require("herdr-sessionizer").open()` directly in your own `keymaps.lua` instead of via `keys`:
>
> ```lua
> vim.keymap.del({ "n", "v", "i" }, "<C-f>")
> vim.keymap.set("n", "<C-f>", function()
>   require("herdr-sessionizer").open()
> end, { desc = "Open herdr-sessionizer" })
> ```

## Configuration

```lua
require("herdr-sessionizer").setup({
  -- Show a vim.notify() reminder when Neovim isn't running inside a herdr
  -- pane, since open() is a no-op there.
  notify_outside_herdr = true,
})
```
