# ─── Portable zsh additions ───────────────────────────────────────────────────
# Sourced by ~/.zshrc via: source ~/dotfiles/zshrc
# Machine-specific blocks (conda init, PATH overrides) live in ~/.zshrc itself.

export PATH="$HOME/.local/bin:$PATH"

# ─── History ──────────────────────────────────────────────────────────────────
HISTSIZE=50000
SAVEHIST=50000
HISTFILE=~/.zsh_history
setopt HIST_IGNORE_DUPS       # don't record duplicates
setopt HIST_IGNORE_SPACE      # don't record lines starting with a space
setopt SHARE_HISTORY          # share history across terminal windows
setopt HIST_VERIFY            # show command before running from history

# ─── Completion ───────────────────────────────────────────────────────────────
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select                      # arrow-key menu
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'   # case-insensitive

# ─── Better navigation ────────────────────────────────────────────────────────
# zoxide: smarter cd (use 'z' instead of 'cd')
eval "$(zoxide init zsh)"

# fzf: fuzzy finder — Ctrl+R for history, Ctrl+T for files, Alt+C for dirs
eval "$(fzf --zsh)"
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --preview-window=wrap"

# ─── Syntax highlighting & autosuggestions ────────────────────────────────────
# Must be sourced in this order (highlighting last)
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#6c7086"   # subtle grey suggestions
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
bindkey '^ ' autosuggest-accept                 # Ctrl+Space to accept suggestion

source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ─── Aliases ──────────────────────────────────────────────────────────────────
# eza replaces ls
alias ls='eza --icons --group-directories-first'
alias ll='eza --icons --group-directories-first -la --git'
alias lt='eza --icons --tree --level=2'
alias ltt='eza --icons --tree --level=3'

# bat replaces cat
alias cat='bat --style=plain'
alias catp='bat'                 # 'catp' for bat with full paging/styling

# Convenience
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias mkdir='mkdir -p'
alias cp='cp -iv'
alias mv='mv -iv'

# ─── Starship prompt ──────────────────────────────────────────────────────────
# Must be last
eval "$(starship init zsh)"
