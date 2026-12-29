# dotfiles

![banner](banner.png)

My macOS dotfiles for personal and work machines, managed with [chezmoi](https://chezmoi.io):

- [Aerospace](https://github.com/nikitabobko/AeroSpace)
- [Ghostty](https://ghostty.org)
- [Zsh](https://zsh.org/)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
- [tmux](https://github.com/tmux/tmux)
- [Neovim](https://neovim.io) ([separate repo](https://github.com/djamseed/nvim), cloned into `~/.config/nvim`)

## New machine

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply djamseed
```

It asks for the machine profile (`personal` or `work`), your git name and email, then installs
Xcode CLT, Homebrew and the Brewfiles, writes the dotfiles, and applies the macOS defaults once. Restart when done.

## Migrating from the old symlink setup

`~/.config/*` currently symlinks into `~/.dotfiles`. Remove those links first, or chezmoi writes through them.

```sh
brew install chezmoi
chezmoi init djamseed                     # answer the prompts
mv ~/.dotfiles/.config/tmux/plugins /tmp/tmux-plugins 2>/dev/null
fd -H -t l -d 1 . ~ ~/.config -x sh -c 'case "$(readlink "$1")" in "$HOME"/.dotfiles/*) rm "$1";; esac' _ {}
chezmoi diff                              # review
chezmoi apply
mv /tmp/tmux-plugins ~/.config/tmux/plugins 2>/dev/null
rm -rf ~/.dotfiles
```

## Daily use

| Command | Does |
| --- | --- |
| `chezmoi edit --apply <file>` | Edit a managed file and apply it |
| `chezmoi re-add` | Pull local edits back into the repo |
| `chezmoi diff` | Show what `apply` would change |
| `chezmoi update` | `git pull` + apply |
| `chezmoi cd` | Open a shell in the repo |

## Personal vs work

Almost everything is shared. Differences live in:

- `Brewfile.personal` / `Brewfile.work` (on top of `Brewfile`)
- `aerospace.toml.tmpl` and `1Password/ssh/agent.toml.tmpl` (`{{ if eq .profile "work" }}`)

Secrets and machine-only settings go in `~/.privaterc`, sourced if present:

```sh
export SOME_API_KEY="..."
```
