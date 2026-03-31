#!/bin/bash
# Assignment 3: Disk and Permission Auditor
# Author: Harsh Sahu
# Reg No: 24BAI10561

# Personal Details
name="Harsh Sahu"
regno="24BAI10561"

# The directories I want to audit — these are standard in Linux
dirs_to_audit="/etc /var/log /home /usr/bin /tmp"

echo "--------------------------------------------------"
echo "          Disk and Permission Auditor             "
echo "--------------------------------------------------"
echo "Name      : $name"
echo "Reg No    : $regno"
echo "--------------------------------------------------"
echo ""

# Loop through each directory and print its info
for folder in $dirs_to_audit; do

    # Check if the folder exists on this system
    if [ -d "$folder" ]; then

        # Using ls -ld to find the permissions, owner, and group
        # awk is used to pull the specific columns we need
        perms=$(ls -ld "$folder" | awk '{print $1}')
        owner=$(ls -ld "$folder" | awk '{print $3}')
        group=$(ls -ld "$folder" | awk '{print $4}')

        # du -sh gives us the disk usage in human readable format (K, M, or G)
        # 2>/dev/null hides the errors if we don't have permission to scan a folder
        size=$(du -sh "$folder" 2>/dev/null | cut -f1)

        echo "Folder    : $folder"
        echo "  Perms   : $perms"
        echo "  Owner   : $owner"
        echo "  Group   : $group"
        echo "  Size    : $size"
        echo ""

    else
        # If the directory isn't found
        echo "Folder    : $folder"
        echo "  Status  : Not found on this machine"
        echo ""
    fi

done

echo "--------------------------------------------------"
echo "Git User Config File Check:"
echo "--------------------------------------------------"

# Checking the hidden git config file in the home directory
git_conf="$HOME/.gitconfig"

if [ -f "$git_conf" ]; then
    echo "Found at  : $git_conf"

    # Show the permissions and owner of the file
    file_info=$(ls -la "$git_conf" | awk '{print $1, $3, $4}')
    echo "Details   : $file_info"
    echo ""
    echo "Current Contents:"
    # Read the file
    cat "$git_conf"
else
    echo "Not found : $git_conf"
    echo "You can set it up using 'git config --global' commands."
fi

echo "--------------------------------------------------"
echo "Done."
echo "--------------------------------------------------"
