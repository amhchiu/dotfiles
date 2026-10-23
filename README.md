https://www.gnu.org/software/stow/manual/stow.html symlink package manager

```
stow <package-name>
stow -D <package-name>
stow -R <package-name>
```

## Setup on new machine

On a fresh machine, after cloning, install the Homebrew packages:

```
git clone git@github.com:amhchiu/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
brew bundle
```

Create `~/.config` first so Stow doesn't fold it into the nvim package, then
link the packages:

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

The `herdr` package contains:

- `~/.config/herdr/config.toml`
- `~/.local/bin/herdr-voice-async` (`prefix+space` voice dictation)

Voice dictation also needs `sox`, `whisper.cpp` (both in the Brewfile), macOS
`afplay`, and the Whisper model at
`~/.local/share/whisper-models/ggml-large-v3-turbo-q5_0.bin`. The model is not
versioned. While active, the status appears as an extra row under the current
workspace in the Spaces sidebar and disappears when dictation ends.

Notes:
- mkdir -p ~/.config matters on a truly fresh machine. Without it, stow nvim can make ~/.config itself a symlink to the nvim package, which complicates adding herdr later.
- `stow --no-folding herdr` prevents `~/.config/herdr` and `~/.local/bin` from being folded into the repo. Herdr writes runtime state to the former, and the latter contains other binaries.
- If Herdr already created ~/.config/herdr/config.toml before you stow, move it aside first:
```
mv ~/.config/herdr/config.toml ~/.config/herdr/config.toml.bak
```
- `Brewfile` is a curated list. To see the machine's full installed state when adding a package, run `brew bundle dump --file=-` and copy the relevant entries.
