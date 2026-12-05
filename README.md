## Dotfiles

The real config files live in this repo. Each file's usual location is a symlink pointing here, so edits made in place are edits to the repo. Just commit.

| Repo file | Symlink location |
| --- | --- |
| `nvim/init.lua` | `~/.config/nvim/init.lua` |
| `zsh/.zprofile` | `~/.zprofile` |
| `tmux/.tmux.conf` | `~/.tmux.conf` |
| `rex/init.lua` | `~/.config/rex/init.lua` |

### Setup on a new device

Clone the repo to `~/projects/rutigs/dotfiles`, then back up or remove any existing files at the symlink locations (`ln` won't overwrite them) and run:

```sh
cd ~/projects/rutigs/dotfiles
mkdir -p ~/.config/nvim ~/.config/rex
ln -s "$PWD/nvim/init.lua"  ~/.config/nvim/init.lua
ln -s "$PWD/zsh/.zprofile"  ~/.zprofile
ln -s "$PWD/tmux/.tmux.conf" ~/.tmux.conf
ln -s "$PWD/rex/init.lua"   ~/.config/rex/init.lua
```
