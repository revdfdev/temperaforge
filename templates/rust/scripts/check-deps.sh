#!/usr/bin/env bash
# Enforce that *-core crates depend on no other workspace crate. Exit 1 on any violation.
set -euo pipefail
cd "$(dirname "$0")/.."
cargo metadata --format-version 1 --no-deps | python3 -c '
import json, sys
m = json.load(sys.stdin)
members = {p["name"] for p in m["packages"]}
bad = [(p["name"], d["name"]) for p in m["packages"] if p["name"].endswith("-core")
       for d in p["dependencies"] if d["name"] in members]
for core, dep in bad:
    print(f"{core} depends on workspace crate {dep}: core must stay independent")
sys.exit(f"{len(bad)} dependency violation(s)") if bad else print("deps ok")
'
