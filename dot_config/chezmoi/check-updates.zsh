# Loaded by interactive zsh shells. The cache and lock are shared by tabs.
_chezmoi_check_updates() (
  emulate -L zsh
  zmodload zsh/datetime && zmodload zsh/system && zmodload zsh/zselect || return
  local cache=${XDG_CACHE_HOME:-$HOME/.cache}/chezmoi-update-check
  local next=0 lock repo fetch watchdog remote
  local -i interval=900

  [[ ! -r $cache/next ]] || read -r next < "$cache/next"
  [[ $next == <-> ]] && (( EPOCHSECONDS < next )) && return

  umask 077
  mkdir -p -- "$cache" && : >> "$cache/lock" || return
  zsystem flock -t 0 -f lock "$cache/lock" || return
  [[ ! -r $cache/next ]] || read -r next < "$cache/next"
  [[ $next == <-> ]] && (( EPOCHSECONDS < next )) && return
  print -r -- $(( EPOCHSECONDS + interval )) > "$cache/next"

  repo=$(chezmoi source-path) || return
  GIT_TERMINAL_PROMPT=0 SSH_ASKPASS_REQUIRE=never \
    git -C "$repo" -c credential.interactive=false fetch --quiet \
      --no-write-fetch-head origin +refs/heads/main:refs/remotes/origin/main &
  fetch=$!
  (
    zselect -t 3000
    kill -TERM "$fetch" 2>/dev/null
    zselect -t 200
    kill -KILL "$fetch" 2>/dev/null
  ) &
  watchdog=$!

  if wait "$fetch"; then
    remote=$(git -C "$repo" rev-parse --verify refs/remotes/origin/main) || remote=
    if [[ -n $remote ]] && git -C "$repo" rev-parse --verify HEAD >/dev/null; then
      git -C "$repo" merge-base --is-ancestor "$remote" HEAD
      case $? in
        0) : > "$cache/pending"; interval=86400 ;;
        1) print -r -- "$remote" > "$cache/pending"; interval=86400 ;;
      esac
    fi
  fi
  kill "$watchdog" 2>/dev/null
  wait "$watchdog" 2>/dev/null
  print -r -- $(( EPOCHSECONDS + interval )) > "$cache/next"
)

_chezmoi_update_notice() (
  emulate -L zsh
  local cache=${XDG_CACHE_HOME:-$HOME/.cache}/chezmoi-update-check
  local lock pending seen repo

  [[ -s $cache/pending ]] || return 0
  zmodload zsh/system || return 0
  zsystem flock -t 0 -f lock "$cache/lock" 2>/dev/null || return 0
  read -r pending < "$cache/pending" || return 0
  [[ ! -r $cache/seen ]] || read -r seen < "$cache/seen"
  [[ $pending != "$seen" ]] || return 0

  repo=$(chezmoi source-path) || return 0
  git -C "$repo" merge-base --is-ancestor "$pending" HEAD 2>/dev/null
  if [[ $? == 1 ]]; then
    print -r -- "$pending" > "$cache/seen" || return 0
    print -r -- 'Chezmoi updates available. Run chezmoi update when ready.'
  fi
  return 0
)

if (( $+commands[chezmoi] && $+commands[git] )); then
  autoload -Uz add-zsh-hook
  add-zsh-hook precmd _chezmoi_update_notice
  _chezmoi_check_updates </dev/null >/dev/null 2>&1 &!
fi
