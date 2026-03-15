#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing dotfiles from $DOTFILES"

# ─── 1. Homebrew ──────────────────────────────────────────────────────────────
if ! command -v brew &>/dev/null; then
  echo "==> Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# ─── 2. Packages ──────────────────────────────────────────────────────────────
echo "==> Installing packages via Homebrew..."
brew install starship fzf zoxide eza bat zsh-autosuggestions zsh-syntax-highlighting

# ─── 3. Starship config symlink ───────────────────────────────────────────────
echo "==> Symlinking starship.toml..."
mkdir -p "$HOME/.config"
if [ -f "$HOME/.config/starship.toml" ] && [ ! -L "$HOME/.config/starship.toml" ]; then
  mv "$HOME/.config/starship.toml" "$HOME/.config/starship.toml.bak"
  echo "    Backed up existing starship.toml to starship.toml.bak"
fi
ln -sf "$DOTFILES/config/starship.toml" "$HOME/.config/starship.toml"
echo "    Linked: ~/.config/starship.toml -> $DOTFILES/config/starship.toml"

# ─── 4. Source dotfiles/zshrc from ~/.zshrc ───────────────────────────────────
ZSHRC="$HOME/.zshrc"
SOURCE_LINE="source $DOTFILES/zshrc"

touch "$ZSHRC"
if grep -qF "$SOURCE_LINE" "$ZSHRC"; then
  echo "==> ~/.zshrc already sources dotfiles/zshrc — skipping"
else
  echo "" >> "$ZSHRC"
  echo "# Dotfiles" >> "$ZSHRC"
  echo "$SOURCE_LINE" >> "$ZSHRC"
  echo "==> Added '$SOURCE_LINE' to ~/.zshrc"
fi

# ─── 5. Next steps ────────────────────────────────────────────────────────────
echo ""
echo "Done! Next steps:"
echo "  1. If you use conda, run:  conda init zsh"
echo "  2. Reload your shell:      source ~/.zshrc"
echo "  3. Install a Nerd Font for icons (e.g. JetBrainsMono Nerd Font)"
echo "     https://www.nerdfonts.com/font-downloads"
