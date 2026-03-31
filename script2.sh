#!/bin/bash
# Script 2: FOSS Package Inspector

PACKAGE="git"

# Check if package is installed (robust method)
if dpkg -l | grep -w "$PACKAGE" > /dev/null 2>&1; then
    echo "$PACKAGE is installed."
    dpkg -l | grep -w "$PACKAGE"
else
    echo "$PACKAGE is NOT installed."
fi

# Case statement for philosophy notes
case $PACKAGE in
    git) echo "Git: distributed version control empowering developers worldwide" ;;
    apache2) echo "Apache: the web server that built the open internet" ;;
    mysql) echo "MySQL: open source at the heart of millions of apps" ;;
    firefox) echo "Firefox: privacy-focused browsing for everyone" ;;
    *) echo "Unknown package: open source still drives innovation!" ;;
esac
