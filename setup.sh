#!/bin/bash
# One-time setup for Glide on macOS.
set -e
cd "$(dirname "$0")"
PY=python3
if ! $PY -c "import tkinter" 2>/dev/null; then
  echo "Your Python has no tkinter. Install Python from python.org (or: brew install python-tk) and rerun."
  exit 1
fi
$PY -m venv .venv
.venv/bin/pip install --upgrade pip -q
.venv/bin/pip install -r requirements.txt -q
echo
echo "Done. Start Glide with:  ./glide.sh"
