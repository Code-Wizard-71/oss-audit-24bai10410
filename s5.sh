#!/bin/bash
# Generates a simple open-source manifesto file

read -p "Tool you use daily: " TOOL
read -p "Freedom means: " FREEDOM
read -p "What will you build: " BUILD

DATE=$(date '+%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

# Write to file
echo "On $DATE, I reflect on open source." > $OUTPUT
echo "I use $TOOL daily, which represents $FREEDOM to me." >> $OUTPUT
echo "I want to build $BUILD and share it freely." >> $OUTPUT

# Show result
echo "Saved to $OUTPUT"
cat $OUTPUT