https://www.gnu.org/software/stow/manual/stow.html symlink package manager

```
stow <package-name>
stow -D <package-name>
stow -R <package-name>
```

## Setup on new machine

On a fresh machine, after cloning:
```
git clone git@github.com:amhchiu/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

# Create ~/.config first so Stow doesn't fold it into the nvim package
```
mkdir -p ~/.config

stow nvim
stow tmux
stow vim
stow --no-folding herdr
```
Then verify:
```
herdr config check
```

Notes:
- mkdir -p ~/.config matters on a truly fresh machine. Without it, stow nvim can make ~/.config itself a symlink to the nvim package, which complicates adding herdr later.
- If Herdr already created ~/.config/herdr/config.toml before you stow, move it aside first:
```
mv ~/.config/herdr/config.toml ~/.config/herdr/config.toml.bak
```
