local M = {}

M.config = {
  -- Show a vim.notify() reminder when Neovim isn't running inside a herdr
  -- pane, since open() is a no-op there.
  notify_outside_herdr = true,
}

-- Open the fuzzy project/workspace picker.
--
-- Inside a herdr pane ($HERDR_ENV=1), this opens a fresh, focused herdr tab
-- (async, the same pattern a `lazygit` popup uses) and runs
-- `herdr-sessionizer` there. The tab closes itself via its own
-- $HERDR_TAB_ID once the picker exits, whether a project was picked or the
-- picker was cancelled.
--
-- A synchronous `:!herdr-sessionizer` was tried first and rejected: it runs
-- entirely inside Neovim's own pane pty, and a workspace-focus change made
-- from a backgrounded pane doesn't reliably repaint the herdr client, so it
-- looks like nothing happened.
--
-- Outside herdr there's no running session to open a tab in, and driving an
-- interactive full-screen `herdr` takeover through `:!` isn't reliable
-- either, so this is a no-op - the same as the tmux-sessionizer nvim keymap
-- this replaced, which did nothing when Neovim wasn't already inside tmux.
function M.open()
  if vim.env.HERDR_ENV ~= "1" then
    if M.config.notify_outside_herdr then
      vim.notify(
        "Not inside a herdr session.\nherdr-sessionizer needs an\nexisting session to open in.",
        vim.log.levels.WARN,
        { title = "herdr-sessionizer" }
      )
    end
    return
  end

  local cwd = vim.fn.shellescape(vim.fn.getcwd())
  local cmd = "pane_id=$(herdr tab create --workspace \"$HERDR_WORKSPACE_ID\" --cwd "
    .. cwd
    .. " --focus | jq -r '.result.root_pane.pane_id') && "
    .. "herdr pane run \"$pane_id\" 'herdr-sessionizer; herdr tab close \"$HERDR_TAB_ID\"'"
  vim.fn.jobstart({ "sh", "-c", cmd }, { detach = true })
end

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

return M
