# SPDX-License-Identifier: MPL-2.0
autoload -Uz compinit
() {
  local cache=${XDG_CACHE_HOME:-$HOME/.cache}/zsh
  local extra=${XDG_DATA_HOME:-$HOME/.local/share}/zsh/site-functions
  local dump=$cache/zcompdump-$ZSH_VERSION
  [[ -d $extra ]] && fpath=("$extra" $fpath)
  [[ -d $cache ]] || command mkdir -p -m 700 -- "$cache" || return 1

  # Audit fpath on every start. Rebuild daily even if the file count hasn't changed.
  local -a fresh=("$dump"(N.Umh-24))
  if (( $#fresh )); then
    compinit -i -d "$dump"
  else
    compinit -i -d "$dump" -D && compdump
  fi
}

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{blue}%B%d%b%f'
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' rehash true
