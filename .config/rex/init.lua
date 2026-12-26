-- Rex configuration: ports herdr/tmux keybindings.
-- Prefix: ctrl+t, followed by a key (e.g. ctrl+t then " for a horizontal split).
-- Reload with: rex config reload

local P = "ctrl+t>"  -- prefix sequence

-- Panes: focus
rex.bind(P .. "h", "pane.focus.left")
rex.bind(P .. "j", "pane.focus.down")
rex.bind(P .. "k", "pane.focus.up")
rex.bind(P .. "l", "pane.focus.right")
-- Direct pane focus without prefix (herdr: ctrl+alt+h/j/k/l)
rex.bind("ctrl+alt+h", "pane.focus.left")
rex.bind("ctrl+alt+j", "pane.focus.down")
rex.bind("ctrl+alt+k", "pane.focus.up")
rex.bind("ctrl+alt+l", "pane.focus.right")

-- Last pane (herdr: prefix+p / ctrl+\ ; tmux: C-\)
rex.bind(P .. "p", "pane.focus_previous")
rex.bind("ctrl+\\", "pane.focus_previous")

-- Cycle panes (herdr: prefix+tab / ctrl+space)
rex.bind(P .. "tab", "pane.focus_next")
rex.bind("ctrl+space", "pane.focus_next")
rex.bind(P .. "shift+tab", "pane.focus_previous")

-- Panes: split (tmux/herdr: prefix+% vertical, prefix+" horizontal)
rex.bind(P .. "shift+5", "pane.split.right")   -- prefix+%
rex.bind(P .. "shift+'", "pane.split.down")   -- prefix+"

-- Zoom (tmux: prefix+z)
rex.bind(P .. "z", "pane.zoom")

-- Tabs (tmux/herdr: prefix+c new, prefix+n/p next/prev, prefix+1..9 goto)
rex.bind(P .. "c", "client.tab.new")
rex.bind(P .. "n", "client.tab.next")
rex.bind(P .. "shift+n", "client.tab.new")     -- herdr: new workspace -> new tab here
rex.bind(P .. "shift+t", "client.tab.rename")
rex.bind("ctrl+t>shift+x", "client.tab.close")
for i = 1, 9 do
  rex.bind(P .. i, "client.tab.goto", { index = i })
end

-- Sessions (tmux: prefix+d detach; herdr: prefix+q)
rex.bind(P .. "d", "session.new")
rex.bind(P .. "s", "session.switch")

-- Session cycling (tmux: prefix+( previous, prefix+) next)
rex.bind(P .. "shift+9", "session.previous")   -- prefix+(
rex.bind(P .. "shift+0", "session.next")       -- prefix+)

-- Session list picker (herdr: prefix+o; tmux: prefix+s / prefix+w)
rex.bind(P .. "shift+o", "session.switch")   -- prefix+O
rex.bind(P .. "o", "pane.go_to")             -- everything: panes, tabs, sessions

-- Copy mode (tmux: prefix+[ , v select, y yank)
rex.bind(P .. "[", "pane.copy_mode.enter")
rex.bind(P .. "]", "pane.paste")

-- Resize mode (tmux/herdr: prefix+r), arrows resize
rex.mode("resize", { exclusive = true })
rex.bind(P .. "r", "client.mode.enter", { name = "resize" })
rex.bind("resize/left",  "pane.resize", { direction = "left" })
rex.bind("resize/right", "pane.resize", { direction = "right" })
rex.bind("resize/up",    "pane.resize", { direction = "up" })
rex.bind("resize/down",  "pane.resize", { direction = "down" })
rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/l", "pane.resize", { direction = "right" })
rex.bind("resize/=", "pane.balance")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("resize/enter", "client.mode.exit")
