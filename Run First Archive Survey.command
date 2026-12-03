#!/bin/bash
# The Mac twin of "Run First Archive Survey.bat".
cd "$(dirname "$0")" || exit 1
PROJECT_DIR="$PWD"
export PYTHONPATH="$PROJECT_DIR/src"
DATA_DIR="${LOST_NOTATION_DATA:-$HOME/LostNotationData}"
mkdir -p "$DATA_DIR"
SURVEY_LOG="$DATA_DIR/latest-survey.log"
SURVEY_PAGES=120

echo "Lost Notation Project survey log" > "$SURVEY_LOG"
echo "Started: $(date)" >> "$SURVEY_LOG"
echo "Making the next $SURVEY_PAGES archive index requests, most promising sections first."
echo "This takes roughly one to two hours and downloads no pages."
echo "Progress is saved after every page: you can close this window at any time"
echo "and run this file again later to continue where it stopped."
echo
python3 -m lost_notation.cli --data-dir "$DATA_DIR" discover-ia-seeds \
    --input "$PROJECT_DIR/examples/wayback-seeds.jsonl" --pages "$SURVEY_PAGES" \
    --dry-run --log "$SURVEY_LOG" 2>> "$SURVEY_LOG"
SURVEY_EXIT=$?

echo
if [ "$SURVEY_EXIT" -ne 0 ]; then
    echo "The survey stopped unexpectedly. The full diagnostic follows and is saved in $SURVEY_LOG"
    echo
    cat "$SURVEY_LOG"
else
    echo "Finished. Any matching sites are waiting in Review on the dashboard."
fi
read -r -p "Press Return to close."
