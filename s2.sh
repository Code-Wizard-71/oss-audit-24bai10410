#!/bin/bash
# Checks if a package is installed and shows info

PACKAGE="git"

# Check installation
if command -v $PACKAGE &>/dev/null; then
    echo "$PACKAGE is installed."
    $PACKAGE --version
else
    echo "$PACKAGE is NOT installed."
fi

# Basic description
case $PACKAGE in
    git) echo "Git: distributed version control system" ;;
    apache2) echo "Apache: web server" ;;
    mysql) echo "MySQL: database system" ;;
    firefox) echo "Firefox: web browser" ;;
    *) echo "Unknown package" ;;
esac