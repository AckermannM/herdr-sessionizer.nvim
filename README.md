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
  event = "VeryLazy",
  opts = {},
}
```

> [!IMPORTANT]
> LazyVim binds `<C-f>` by default. Don't bind your own key via this plugin's `keys` spec or its
> `config` function - neither is guaranteed to run after LazyVim sets that default (confirmed in
> practice: it's a race, and the default wins as often as not). The one place LazyVim *guarantees*
> runs after its own defaults are set is your own `lua/config/keymaps.lua`. Bind it there instead:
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
