export EDITOR=nvim

# eza: use contrasting colors from Ghostty's Vague palette
# export EZA_COLORS="di=1;35:ex=32:ln=33:fi=0:or=1;31"
export EZA_COLORS="di=1;34:ex=1;32:ln=36:or=1;31:fi=0"
# Load plugins
source ~/.plugins.zsh

# Load aliases
source ~/.aliases.zsh

# Load functions
source ~/.functions.zsh

# Local binaries & Pi
export PATH="$HOME/.local/bin:$HOME/.pi/agent/bin:$PATH"

# Prompt, starship, zoxide, mise
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"
command -v thefuck >/dev/null 2>&1 && eval "$(thefuck --alias)"
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
command -v mise >/dev/null 2>&1 && eval "$(mise activate zsh)"

# Autocompletado nativo (con Docker CLI completions si existen)
[ -d "$HOME/.docker/completions" ] && fpath=("$HOME/.docker/completions" $fpath)
autoload -Uz compinit
compinit

[ -f ~/.secrets ] && source ~/.secrets
