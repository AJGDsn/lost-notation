#!/bin/bash
# The Mac twin of "Lost Notation Project - iPad.bat": the archive stays on
# this Mac and an iPad uses it over the private home network.
cd "$(dirname "$0")" || exit 1
export PYTHONPATH="$PWD/src"
DATA_DIR="${LOST_NOTATION_DATA:-$HOME/LostNotationData}"
mkdir -p "$DATA_DIR"
if ! command -v python3 >/dev/null 2>&1; then
    echo "Python 3 was not found. Install it from https://www.python.org/downloads/ and run this again."
    read -r -p "Press Return to close."
    exit 1
fi
echo "============================================================="
echo "             Lost Notation Project - iPad mode"
echo "============================================================="
echo
echo "This keeps the archive on this Mac and lets an iPad use it over"
echo "your private home network. The normal launcher still works too."
echo
echo "If the Mac asks whether Python may accept incoming network"
echo "connections, choose Allow."
echo
if ! python3 -m lost_notation.cli --data-dir "$DATA_DIR" dashboard --lan --open; then
    echo
    echo "The dashboard stopped unexpectedly. Make sure the normal"
    echo "Lost Notation launcher is not already running, then try again."
    read -r -p "Press Return to close."
fi
