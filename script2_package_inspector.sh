#!/bin/bash
# Assignment 2: OSS Package Inspector
# Author: Harsh Sahu
# Reg No: 24BAI10561

# Personal Info
name="Harsh Sahu"
regno="24BAI10561"

# The package I want to check
package="git"

echo "--------------------------------------------------"
echo "          FOSS Package Information Check         "
echo "--------------------------------------------------"
echo "Student Name: $name"
echo "Reg Number  : $regno"
echo "Testing     : $package"
echo "--------------------------------------------------"

# dpkg -s checks if a package is installed in Debian/Ubuntu
# Redirecting output so it's clean
if dpkg -s "$package" > /dev/null 2>&1; then
    echo "Current Status: INSTALLED"
    echo ""

    # Getting only the basic details like Version, Maintainer, etc.
    echo "Package Details:"
    dpkg -s "$package" | grep -E "^Version|^Maintainer|^Homepage"

    echo ""
    # Showing where the binary is located
    echo "Path to binary:"
    which "$package"

else
    # If not found, tell the user how to install it
    echo "Current Status: NOT INSTALLED"
    echo "To install, try: sudo apt install $package"
fi

echo ""
echo "--------------------------------------------------"
echo "History and Philosophy:"
echo "--------------------------------------------------"

# Using a case statement to show different info for different tools
case "$package" in
    git)
        echo "Git was built by Linus Torvalds back in 2005."
        echo "He needed it for the Linux kernel project."
        echo "Now it's the most used version control tool for dev teams."
        ;;
    apache2)
        echo "Apache has been around since 1995. It powers many web servers."
        ;;
    firefox)
        echo "Firefox is made by Mozilla. It focuses on privacy and freedom."
        ;;
    *)
        # Default message if the package is not in my list above
        echo "$package is a free and open source tool."
        echo "It lets anyone study, modify, and share their work."
        ;;
esac

echo "--------------------------------------------------"
echo "Done."
echo "--------------------------------------------------"
