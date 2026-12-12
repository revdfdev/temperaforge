#!/usr/bin/env bash
# Enforce module layering from AGENTS.md using `go list`.
#   scripts/check-layers.sh                   fail on any violation not in the baseline
#   scripts/check-layers.sh --write-baseline  record today's violations (adopting an existing repo)
# The baseline (scripts/check-layers.baseline) only shrinks: fix a violation, then remove its line.
set -euo pipefail
cd "$(dirname "$0")/.."
baseline=scripts/check-layers.baseline
mod=$(go list -m)
found=$(go list -f '{{.ImportPath}}{{range .Imports}} {{.}}{{end}}' ./... | awk -v m="$mod/internal/" '
  function part(p, n,   a) { sub(m, "", p); split(p, a, "/"); return a[n] }
  function layer(p) { return (p ~ /\/transport(\/|$)/) ? "transport" : (p ~ /\/service(\/|$)/) ? "service" \
    : (p ~ /\/repository(\/|$)/) ? "repository" : (p ~ /\/models(\/|$)/) ? "models" : "" }
  {
    from = $1; if (index(from, m) != 1) next
    fm = part(from, 1); fl = layer(from)
    for (i = 2; i <= NF; i++) {
      to = $i; if (index(to, m) != 1) continue
      tm = part(to, 1); tl = layer(to); bad = ""
      if (fm != tm && fm != "bootstrap" && (tl == "repository" || tl == "transport"))
        bad = "module " fm " reaches into " tm "/" tl " (use " tm "/service)"
      else if (fl == "transport" && tl == "repository") bad = "transport imports repository (move shared types to models)"
      else if (fl == "service" && tl == "transport") bad = "service imports transport"
      else if (fl == "repository" && (tl == "service" || tl == "transport")) bad = "repository imports " tl
      else if (fl == "models" && tl != "models" && tm != "shared" && tm != "platform") bad = "models imports " to
      if (bad != "") { sub(m, "", from); sub(m, "", to); print from " -> " to ": " bad }
    }
  }' | sort -u)

if [ "${1:-}" = "--write-baseline" ]; then
  printf '%s\n' "$found" | sed '/^$/d' > "$baseline"
  echo "baseline: $(grep -c . "$baseline" || true) violation(s) recorded in $baseline"
  exit 0
fi

known=$( [ -f "$baseline" ] && sort -u "$baseline" || true )
new=$(comm -23 <(printf '%s\n' "$found" | sed '/^$/d') <(printf '%s\n' "$known" | sed '/^$/d'))
fixed=$(comm -13 <(printf '%s\n' "$found" | sed '/^$/d') <(printf '%s\n' "$known" | sed '/^$/d'))
[ -n "$fixed" ] && { echo "fixed, remove from $baseline:"; sed 's/^/  /' <<<"$fixed"; }
if [ -n "$new" ]; then printf '%s\n' "$new"; echo "$(grep -c . <<<"$new") new layering violation(s)"; exit 1; fi
echo "layers ok$( [ -n "$known" ] && echo " ($(grep -c . <<<"$known") known in baseline)")"
[ -z "$fixed" ]
