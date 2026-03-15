# dotfiles

My terminal setup — version-controlled and reproducible on any machine.

## What's included

| Tool | Purpose |
|------|---------|
| [starship](https://starship.rs) | Fast, informative shell prompt |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finder (Ctrl+R history, Ctrl+T files, Alt+C dirs) |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | Smarter `cd` — use `z` to jump to frecent dirs |
| [eza](https://github.com/eza-community/eza) | Modern `ls` with icons and git status |
| [bat](https://github.com/sharkdp/bat) | `cat` with syntax highlighting |
| [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) | Fish-style history suggestions |
| [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) | Real-time command syntax coloring |

## Install

```bash
git clone https://github.com/snie2012/dotfiles.git ~/dotfiles
bash ~/dotfiles/install.sh
```

That's it. The script will:
1. Install Homebrew (if missing)
2. Install all packages via `brew install`
3. Symlink `~/dotfiles/config/starship.toml` → `~/.config/starship.toml`
4. Append `source ~/dotfiles/zshrc` to `~/.zshrc`

## After install

```bash
# If you use conda:
conda init zsh

# Reload shell:
source ~/.zshrc
```

## Manual steps

- **Nerd Font** — icons in `eza` and starship require a Nerd Font in your terminal.
  Download from [nerdfonts.com](https://www.nerdfonts.com/font-downloads) and set it in your
  terminal preferences (e.g. JetBrainsMono Nerd Font).

## Design

- `~/dotfiles/zshrc` — portable zsh additions only (history, aliases, plugins, starship init).
  Sourced by `~/.zshrc`, which retains machine-specific blocks like `conda init`.
- `~/dotfiles/config/starship.toml` — symlinked to `~/.config/starship.toml`.
