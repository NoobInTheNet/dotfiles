# SPDX-License-Identifier: MPL-2.0
# shellcheck shell=bash
# A raw diff carries the staged object ID, so no worktree read can race a partial commit.
git diff --cached --raw -z --no-abbrev --no-renames --no-ext-diff --diff-filter=AMT -- ':(top,glob)**/*.md' |
  (
    status=0
    while IFS=' ' read -r -d '' _ mode _ blob _ && IFS= read -r -d '' path; do
      [[ $mode == 100644 || $mode == 100755 ]] || continue
      if ! alerts=$(git cat-file blob "$blob" |
        vale --no-global --config="$VALE_POLICY" --no-exit --output=line --path="$path" --ext=.md); then
        exit 2
      fi
      if [[ -n $alerts ]]; then
        printf '%s\n' "$alerts"
        status=1
      fi
    done
    exit "$status"
  ) || {
  result=("${PIPESTATUS[@]}")
  if ((result[0] != 0)); then exit 2; fi
  exit "${result[1]}"
}
