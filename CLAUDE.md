# dotfiles

Zsh, Vim/Neovim and tmux config. `bootstrap2.sh` symlinks these files into `$HOME`, so an edit
here changes the live shell config on every box that pulls it.

## Gotchas

- `bootstrap2.sh` runs `git pull origin master` and sources `get_plugins.sh` before it links
  anything. To try a change, source the edited file or open a new shell. Run bootstrap only for a
  real install.
- The same files run on macOS and on a Linux box. Guard platform-specific paths with a check,
  because a Linux-only path (a linuxbrew prefix, `/etc/ssl/certs/...`) breaks macOS and the
  reverse. `zshrc` resolves the brew prefix per platform; follow that pattern.
- The checkout is not always at `~/dotfiles` (the README clone path). `alias_help` and
  `show_all_aliases` in `aliases/aliases` hard-code `$HOME/dotfiles/...`, so they print
  "Cheat sheet not found" elsewhere. Don't add more hard-coded checkout paths.
- When you add an alias, add a line to `aliases/alias_cheatsheet.txt`. `acheat` and
  `show_all_aliases` read that file, not the alias definitions.
- This repo is public. Keep hostnames, IPs, tokens and work-only settings out of it. Put them in
  an untracked file that `zshrc` sources behind a `[ -f ... ]` guard, as it does for
  `~/.token_savers`.
- tmux prefix is `C-a`. A new `@plugin` line needs `prefix + I` (TPM install); `prefix + r`
  only reloads plugins that are already cloned.
