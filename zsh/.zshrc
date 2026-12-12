# ── History ────────────────────────────────────────────────────────────────
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE

# ── Editor ────────────────────────────────────────────────────────────────
export EDITOR=nvim
export VISUAL=nvim
# Enable vi mode
bindkey -v

# ── Completion styles ─────────────────────────────────────────────────────
# Configure completion BEFORE compinit.
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:*' fzf-flags --preview-window=right:50%:wrap

# ── Antidote ──────────────────────────────────────────────────────────────
source "$(brew --prefix antidote)/share/antidote/antidote.zsh"

# Directory containing our Zsh configuration.
ZSH_CONFIG_DIR="${ZDOTDIR:-$HOME}"

# ── ez-compinit ────────────────────────────────────────────────────────────

# Enable ez-compinit completion caching.
zstyle ':plugin:ez-compinit' use-cache yes

# Load ez-compinit FIRST, using its own static plugin file.
antidote load \
  "$ZSH_CONFIG_DIR/.zsh_plugins.pre.txt" \
  "$ZSH_CONFIG_DIR/.zsh_plugins.pre.zsh"

# Initialise completion using ez-compinit's optimisations.
run-compinit

# ── FZF shell integration ─────────────────────────────────────────────────
# Keep after compinit and before fzf-tab.
[[ -r "$HOME/.fzf.zsh" ]] && source "$HOME/.fzf.zsh"


# ── UV environment ────────────────────────────────────────────────────────
[[ -r "$HOME/.local/bin/env" ]] && source "$HOME/.local/bin/env"


# ── Starship ───────────────────────────────────────────────────────────────
if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi


# ── Zoxide ─────────────────────────────────────────────────────────────────
if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi


# ──  fnm   ─────────────────────────────────────────────────────────────────
if (( $+commands[fnm] )); then
  eval "$(fnm env --use-on-cd --shell zsh)"
fi


# ── Aliases ────────────────────────────────────────────────────────────────
[[ -r "$HOME/.zsh_aliases" ]] && source "$HOME/.zsh_aliases"


# ── Antidote: Remaining plugins ────────────────────────────────────────────
# Plugin resolution order:
# 1. fzf-tab
# 2. zsh-sage
# 3. zsh-syntax-highlighting (LAST)

antidote load \
  "$ZSH_CONFIG_DIR/.zsh_plugins.txt" \
  "$ZSH_CONFIG_DIR/.zsh_plugins.zsh"


# ── zsh-sage keybindings ──────────────────────────────────────────────────

bindkey -M viins '^[[C' sage-accept
bindkey -M viins '^[OC' sage-accept
bindkey -M viins '^[[1;3C' sage-accept-word  # Option+Right
bindkey -M viins '^[f' sage-accept-word


# ── End of configuration ──────────────────────────────────────────────────

# Golang overwride default go install path
export GOPATH="$HOME/.local/share/go"
export PATH="$PATH:$GOPATH/bin"
