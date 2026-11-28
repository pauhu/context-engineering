#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a question set result with no rule or budget version, or no not-found case.
[ -d evals ] || { echo "FAIL: evals/ is missing"; exit 1; }
for f in evals/*.md; do
  [ -e "$f" ] || continue
  case "$f" in evals/TEMPLATE.md) continue ;; esac
  for k in "Rule version" "Budget version"; do
    grep -q "^$k:[[:space:]]*[^[:space:]]" "$f" || { echo "FAIL: $f has a blank $k"; exit 1; }
  done
  n=$(sed -n 's/^Not found cases (count):[[:space:]]*//p' "$f" | sed -n 1p)
  case "$n" in ''|*[!0-9]*) echo "FAIL: $f has no whole-number not-found count"; exit 1 ;; esac
  [ "$n" -ge 1 ] || { echo "FAIL: $f has no not-found case in the set"; exit 1; }
done
echo "PASS: evals/"
