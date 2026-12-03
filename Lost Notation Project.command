#!/bin/bash
# The Mac twin of "Lost Notation Project.bat". The working data lives in
# ~/LostNotationData on the Mac (C:\LostNotationData on the PC).
cd "$(dirname "$0")" || exit 1
export PYTHONPATH="$PWD/src"
DATA_DIR="${LOST_NOTATION_DATA:-$HOME/LostNotationData}"
mkdir -p "$DATA_DIR"
if ! command -v python3 >/dev/null 2>&1; then
    echo "Python 3 was not found. Install it from https://www.python.org/downloads/ and run this again."
    read -r -p "Press Return to close."
    exit 1
fi
echo "============================================="
echo "             Lost Notation Project"
echo "============================================="
echo
echo "Opening the research dashboard in your browser..."
echo "Keep this window open while using the project."
echo "Press Ctrl+C here when you have finished."
echo
if ! python3 -m lost_notation.cli --data-dir "$DATA_DIR" dashboard --open; then
    echo
    echo "The dashboard stopped unexpectedly. The message above may explain why."
    read -r -p "Press Return to close."
fi
