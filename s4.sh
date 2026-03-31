#!/bin/bash
# Counts keyword occurrences in a log file

LOGFILE=$1
KEYWORD=${2:-"error"}  # default keyword = error
COUNT=0

# Check file exists
[ ! -f "$LOGFILE" ] && echo "File not found" && exit 1

# Read file line by line
while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "'$KEYWORD' found $COUNT times in $LOGFILE"

# Show last 5 matches
grep -i "$KEYWORD" "$LOGFILE" | tail -5