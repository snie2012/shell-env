# shell-env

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
| Catppuccin Mocha | macOS Terminal color theme |

## Install

```bash
git clone https://github.com/snie2012/shell-env.git ~/Projects/shell-env
bash ~/Projects/shell-env/install.sh
```

That's it. The script will:
1. Install Homebrew (if missing)
2. Install all packages via `brew install`
3. Symlink `~/Projects/shell-env/config/starship.toml` → `~/.config/starship.toml`
4. Append `source ~/Projects/shell-env/zshrc` to `~/.zshrc`

## After install

```bash
# If you use conda:
conda init zsh

# Reload shell:
source ~/.zshrc
```

## Manual steps

- **Terminal theme** — double-click `config/catppuccin-mocha.terminal` to install the color
  theme, then set it as default in Terminal → Settings → Profiles.
- **Font** — the theme uses Menlo Regular, which is built into macOS. No install needed.

## Design

- `~/Projects/shell-env/zshrc` — portable zsh additions only (history, aliases, plugins, starship init).
  Sourced by `~/.zshrc`, which retains machine-specific blocks like `conda init`.
- `~/Projects/shell-env/config/starship.toml` — symlinked to `~/.config/starship.toml`.
