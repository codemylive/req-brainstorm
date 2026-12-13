#!/bin/sh
# PreToolUse wrapper for the req-metacognition gate (fail-open).
# Keeps stdin intact; any interpreter or path failure exits 0.
here=$(CDPATH= cd -- "$(dirname -- "$0")" 2>/dev/null && pwd) || exit 0

if command -v python3 >/dev/null 2>&1; then
  PY=python3
elif [ -x /usr/bin/python3 ]; then
  PY=/usr/bin/python3
else
  echo "[req-metacognition-gate] python3 not found; failing open" >&2
  exit 0
fi

"$PY" -I "$here/req-metacognition-gate.py" || exit 0
