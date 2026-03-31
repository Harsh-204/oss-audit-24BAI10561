#!/bin/bash
# Assignment 4: Log File Analyzer Script
# Author: Harsh Sahu
# Reg No: 24BAI10561

# Personal Details
name="Harsh Sahu"
regno="24BAI10561"

# $1 is the log file path, $2 is the keyword we want to find
logfile=$1
keyword=$2

# If keyword is empty, we default to the word "error"
if [ -z "$keyword" ]; then
    keyword="error"
fi

# Starting count at 0
matches=0

echo "--------------------------------------------------"
echo "             Log File Analyzer Shell             "
echo "--------------------------------------------------"
echo "Name       : $name"
echo "Reg No     : $regno"
echo "--------------------------------------------------"

# Making sure the arguments are given correctly
if [ -z "$logfile" ]; then
    echo "Usage    : ./script4_log_analyzer.sh <logfile> [keyword]"
    echo "Example  : ./script4_log_analyzer.sh /var/log/syslog error"
    exit 1
fi

# Check if the file given actually exists
if [ ! -f "$logfile" ]; then
    echo "Error    : $logfile not found on this machine."
    exit 1
fi

echo "Scanning : $logfile"
echo "Keyword  : $keyword"
echo "--------------------------------------------------"
echo ""

# Reading the file line by line
while IFS= read -r line; do

    # Check if the current line has the keyword in it
    # grep -iq makes it quiet and case-insensitive
    if echo "$line" | grep -iq "$keyword"; then

        # Increment count by 1
        matches=$((matches + 1))

        # Printing each matching line with its number
        echo "Match $matches: $line"
    fi

done < "$logfile"

echo ""
echo "--------------------------------------------------"
echo "Final Result: We found $matches matches in $logfile"
echo "--------------------------------------------------"
echo ""

# Just to show a quick look at the last few matches
echo "Last few matches in the file:"
grep -i "$keyword" "$logfile" | tail -3

echo "--------------------------------------------------"
echo "Done."
echo "--------------------------------------------------"
