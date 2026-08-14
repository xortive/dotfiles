# Portable interactive-shell behavior. Source this only from an approved shell
# entrypoint; this file does not install tools or perform network authentication.

bindkey -v
bindkey '^[' vi-cmd-mode
export KEYTIMEOUT=1

if (( $+commands[fzf] )); then
  source <(fzf --zsh)
  export FZF_DEFAULT_COMMAND='rg --files --glob "!.git/*" --hidden'
fi

alias vim='nvim'
alias vi='nvim'
