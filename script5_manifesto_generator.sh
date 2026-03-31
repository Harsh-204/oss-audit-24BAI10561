#!/bin/bash
# Assignment 5: Open Source Manifesto
# Author: Harsh Sahu
# Reg No: 24BAI10561

# Personal Info
name="Harsh Sahu"
regno="24BAI10561"

echo "--------------------------------------------------"
echo "          Open Source Manifesto Generator          "
echo "--------------------------------------------------"
echo "Name       : $name"
echo "Reg No     : $regno"
echo "--------------------------------------------------"
echo "Please answer these simple questions to build your manifesto."
echo ""

# read -p waits for input and stores it in the variables
read -p "1. An open source tool you use often: " tool_used
read -p "2. Word describing software freedom: " freedom_word
read -p "3. One thing you want to build and share: " build_item

echo ""

# Get the today's date in a simple format
current_date=$(date '+%d %B %Y')

# Get the system username
user_account=$(whoami)

# We save the output to a text file in the same folder
filename="manifesto_${user_account}.txt"

echo "Saving manifesto to: $filename"
echo ""

# Printing the manifesto to a text file
# The { } block captures all the echo outputs and > sends them to the file
{
    echo "================================================"
    echo "         MY OPEN SOURCE MANIFESTO              "
    echo "================================================"
    echo "Created by : $name ($regno)"
    echo "Date       : $current_date"
    echo "------------------------------------------------"
    echo ""
    echo "Every day I am using $tool_used. I didn't pay for it,"
    echo "and I didn't need to ask for permission. Someone just"
    echo "decided to share their work with the world."
    echo ""
    echo "To me, freedom in software means $freedom_word."
    echo "It's about having the right to see how things work,"
    echo "to fix what is broken, and to help others do the same."
    echo ""
    echo "I want to build $build_item and share it freely."
    echo "I believe that open source is the best way to help"
    echo "people learn and create new things together."
    echo ""
    echo "This is my commitment to the open source community."
    echo "================================================"

} > "$filename"

# Confirming everything is done correctly
echo "--------------------------------------------------"
echo "Your Manifesto Content:"
echo ""
cat "$filename"
echo ""
echo "--------------------------------------------------"
echo "Success: Manifesto saved as $filename"
echo "--------------------------------------------------"
