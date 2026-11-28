#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a question type with no required fact line or a blank not-found answer.
f=question-types.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk '
function dn() {
  if (sec != "" && sec !~ /</ && !bad) {
    if (!fb) { bad = 1; print "FAIL: question type [" sec "] has no required fact line"; exit 1 }
    if (!nf) { bad = 1; print "FAIL: question type [" sec "] has a blank Not found answer"; exit 1 }
  }
}
/^## / { dn(); sec = $0; fb = 0; nf = 0; inf = 0; next }
/^Required facts:/ { inf = 1; next }
/^Not found answer:[[:space:]]*[^[:space:]]/ { nf = 1; inf = 0; next }
/^Not found answer:/ { inf = 0; next }
/^- [^[:space:]]/ { if (inf) fb = 1 }
END { if (!bad) dn() }
' "$f" || exit 1
echo "PASS: $f"
