# Keep interactive Git muscle memory from accidentally mutating a Jujutsu repo.
typeset -gA _DOTFILES_JJ_ROOT_CACHE

_dotfiles_jj_workspace_root() {
  emulate -L zsh
  local dir=${1:-$PWD}
  while [[ -n $dir && $dir != / ]]; do
    if [[ -n ${_DOTFILES_JJ_ROOT_CACHE[$dir]+x} ]]; then
      (( _DOTFILES_JJ_ROOT_CACHE[$dir] )) && { print -r -- "$dir"; return 0; }
    fi
    if [[ -d $dir/.jj ]]; then
      _DOTFILES_JJ_ROOT_CACHE[$dir]=1
      print -r -- "$dir"
      return 0
    fi
    _DOTFILES_JJ_ROOT_CACHE[$dir]=0
    dir=${dir:h}
  done
  return 1
}

git() {
  emulate -L zsh
  if [[ -n ${GIT_JJ_ALLOW:-} || -n ${JJ_ALLOW_GIT:-} || (! -t 0 && ! -t 1) ]]; then
    command git "$@"
    return $?
  fi

  if ! _dotfiles_jj_workspace_root >/dev/null; then
    command git "$@"
    return $?
  fi

  print -u2 -- "jj repository: bare git is blocked in an interactive shell."
  print -u2 -- "Use jj, or set GIT_JJ_ALLOW=1 for an intentional raw Git command."
  return 64
}

alias jjs='jj status'
alias jjl='jj log'
alias jjd='jj diff'
