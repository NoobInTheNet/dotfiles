#!/bin/sh
# SPDX-License-Identifier: MPL-2.0
set -eu

set --
for file in docs/decisions/*.md; do
  [ "$file" = docs/decisions/README.md ] || set -- "$@" "$file"
done
[ "$#" -gt 0 ] || exit 1

duplicates=$(printf '%s\n' "$@" | cut -d- -f1 | sort | uniq -d)
if [ -n "$duplicates" ]; then
  printf 'Duplicate ADR prefix\n%s\n' "$duplicates" >&2
  exit 1
fi

rumdl check --no-cache --config 'MD043.headings = [
  "?", "## Context and Problem Statement", "## Considered Options",
  "## Decision Outcome", "### Consequences"
]' "$@"

for file; do
  awk '
    function fail(reason) { print FILENAME ": " reason; failed = 1; exit 1 }
    FNR == 1 && FILENAME !~ /\/[0-9]{4}-[a-z0-9-]+\.md$/ { fail("expected NNNN-title.md") }
    NR == 1 && $0 != "---" { fail("missing front matter") }
    NR == 2 && $0 !~ /^status: (proposed|accepted|rejected|deprecated|superseded by [0-9]+)$/ {
      fail("invalid status")
    }
    NR == 3 && $0 !~ /^date: [0-9]{4}-[0-9]{2}-[0-9]{2}$/ { fail("expected date in YYYY-MM-DD form") }
    NR == 4 && $0 != "---" { fail("unclosed front matter") }
    /^## / { options = ($0 == "## Considered Options") }
    options && /^- / { if (!choices[substr($0, 3)]++) count++ }
    /^## Decision Outcome$/ { outcome = 1; next }
    outcome && NF {
      if ($0 !~ /^Chosen option: "[^"]+", because .+/) fail("explain the choice")
      split($0, parts, "\"")
      if (!(parts[2] in choices)) fail("choose a listed option")
      outcome = 0
    }
    END { if (!failed && count < 2) fail("list at least two distinct options") }
  ' "$file" >&2
done
