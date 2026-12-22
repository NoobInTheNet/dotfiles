# SPDX-License-Identifier: MPL-2.0
# shellcheck shell=bash
export LC_ALL=C
shopt -s dotglob nullglob
strict=0
if [[ $# == 1 && $1 == --strict ]]; then
  strict=1
elif [[ $# != 0 ]]; then
  echo 'usage: home-audit [--strict]' >&2
  exit 2
fi
if [[ $HOME != /* || $HOME == / || -L $HOME || ! -d $HOME ]]; then
  echo 'Expected a home directory on disk.' >&2
  exit 2
fi

status=0
for scope in "${SCOPES[@]}"; do
  root=$HOME
  # Check each component before traversing it, including a redirected .local.
  IFS=/ read -r -a parts <<<"$scope"
  for part in "${parts[@]}"; do
    [[ $part != . ]] || continue
    root+=/$part
    if [[ -L $root || (-e $root && ! -d $root) ]]; then
      printf 'skipped %q\n' "$scope"
      status=$strict
      continue 2
    fi
    [[ -d $root ]] || continue 2
  done
  if [[ ! -r $root || ! -x $root ]]; then
    printf 'skipped %q\n' "$scope"
    status=$strict
    continue
  fi

  for path in "$root"/*; do
    entry=${path#"$HOME/"}
    for pending in "${REVIEW[@]}"; do
      if [[ $entry == "$pending" ]]; then
        printf 'review %q\n' "$entry"
        continue 2
      fi
    done
    for target in "${KNOWN[@]}"; do
      [[ $target != "$entry" && $target != "$entry/"* ]] || continue 2
    done
    printf 'unknown %q\n' "$entry"
    status=$strict
  done
done
exit "$status"
