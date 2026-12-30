# dotfiles

- ansible
- hammerspoon
- skhd
- yabai
- yabai
- sketchybar
- skhd
- tmux
- bash scripts
- zshrc
- borderiq
- rex (`~/.config/rex/init.lua`, stowed via `.config`)
- ai (my coding agents and skills, see [ai/README.md](ai/README.md))

## Rex setup on a new device

1. Install and open the Rex app (or run `rex server install` for a remote Linux host).
2. Run `stow -t "$HOME/.config" -d "$HOME/dotfiles" '.config'` (or `scripts/setup.zsh`, which already stows `.config`).
3. Reload with `rex config reload`.

Note: each Rex server uses its own `~/.config/rex/init.lua`. Connecting to a remote host with `rex -S host` uses that host's Rex config.
