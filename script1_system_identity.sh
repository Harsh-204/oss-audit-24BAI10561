#!/bin/bash
# Assignment 1: System Identity Report
# Author: Harsh Sahu
# Reg No: 24BAI10561

# My Details
name="Harsh Sahu"
regno="24BAI10561"

# Getting the system information using basic commands
# Using lsb_release to get the distribution name
distro_name=$(lsb_release -d | cut -f2)

# Getting the kernel version
kernel_version=$(uname -r)

# Getting the current username
current_user=$(whoami)

# Getting the uptime of the system
system_uptime=$(uptime -p)

# Getting today's date
date_today=$(date)

# Printing the report on screen
echo "--------------------------------------------------"
echo "       Open Source Lab - System Identity          "
echo "--------------------------------------------------"
echo "Name: $name"
echo "Reg No: $regno"
echo "Auditing: Git"
echo "--------------------------------------------------"
echo "OS Distro: $distro_name"
echo "Kernel: $kernel_version"
echo "User: $current_user"
echo "Home Directory: $HOME"
echo "System Uptime: $system_uptime"
echo "Date: $date_today"
echo "--------------------------------------------------"

# Checking if git is installed on the system
if git --version > /dev/null 2>&1; then
    echo "Git status: Installed - $(git --version)"
else
    echo "Git status: Not installed"
fi

echo "--------------------------------------------------"
echo "License: The Linux kernel is under GPL v2 license."
echo "--------------------------------------------------"
