#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a spot check with no checker or a sample size that is not a whole number of at least 1.
[ -d spot-checks ] || { echo "FAIL: spot-checks/ is missing"; exit 1; }
for f in spot-checks/*.md; do
  [ -e "$f" ] || continue
  case "$f" in spot-checks/TEMPLATE.md) continue ;; esac
  grep -q "^Checked by:[[:space:]]*[^[:space:]]" "$f" || { echo "FAIL: $f has no Checked by"; exit 1; }
  n=$(sed -n 's/^Sample size (whole number):[[:space:]]*//p' "$f" | sed -n 1p)
  case "$n" in ''|*[!0-9]*) echo "FAIL: $f has no whole-number sample size"; exit 1 ;; esac
  [ "$n" -ge 1 ] || { echo "FAIL: $f has a sample size of zero"; exit 1; }
done
echo "PASS: spot-checks/"
